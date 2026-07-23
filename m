From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSEnv to fix krisp
Date: Thu, 23 Jul 2026 19:33:42 +0000
Message-ID: <544831.c5062539882@nixpkgs.nixlore.dev>
In-Reply-To: <544831@nixpkgs.nixlore.dev>
References: <544831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544831#issuecomment-5062539882
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this!

I still have the same question I raised here:
https://github.com/NixOS/nixpkgs/pull/506089#issuecomment-4853016989

**What about Darwin?**

After this PR, `pkgs.discord` exposes different package layers on each platform:

- On Darwin, it is the derivation containing `Discord.app`
- On Linux, it is the outer FHS env, while the Discord installation lives in a private `discordWrapped`

That makes `discord.overrideAttrs` platform-dependent and leaves anything that modifies the installed application targeting different layers. What is the intended cross-platform override interface?

This also regresses the Linux interface added in https://github.com/NixOS/nixpkgs/pull/538735

I think it would make sense to introduce this as an opt-in `discord-fhs` package first

If it works well, `discord` could move to the FHS implementation and `discord-fhs` could become an alias. The two packages could share their sources, module fetches, update script, and mod injection, so the temporary maintenance difference would mostly be the Linux runtime layer

Regardless of the migration path, I think the FHS package should expose an overridable inner derivation. There are existing patterns for this:

- `graphite-cli` uses FHS on Linux and returns the unwrapped package on Darwin:
  https://github.com/NixOS/nixpkgs/blob/fdb820602ba46f2f08019e0629c65073675b32e3/pkgs/by-name/gr/graphite-cli/package.nix
- `acli` exposes the inner package of its Linux FHS wrapper as `passthru.unwrapped`:
  https://github.com/NixOS/nixpkgs/blob/ebf0c14e73ac9fef5a0c0e221ed96a0ccb15c3ac/pkgs/by-name/ac/acli/package.nix
- `telegram-desktop` accepts an overridable `unwrapped` package, and `kotatogram-desktop` consumes it using this exact flow:
  https://github.com/NixOS/nixpkgs/blob/3fb7c434d41f50b7ec17ae02b81cb0923fb80bb1/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
  https://github.com/NixOS/nixpkgs/blob/3fb7c434d41f50b7ec17ae02b81cb0923fb80bb1/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix

I think Discord could combine those patterns:

```nix
{ unwrapped ? null, ... }:

let
  finalUnwrapped =
    if unwrapped == null then discordWrapped else unwrapped;
in
buildFHSEnv {
  runScript = "${finalUnwrapped}/opt/${binaryName}/${binaryName}";
  passthru.unwrapped = finalUnwrapped;
}
```

Downstream code could then override the inner derivation and pass it back to the wrapper:

```nix
pkgs.discord.override {
  unwrapped = pkgs.discord.unwrapped.overrideAttrs {
    stageModules = myStageModules;
  };
}
```

I tested this override flow in a minimal FHS package. The wrapper used the overridden inner derivation, including its replacement `stageModules` and `postFixup`

Darwin could use a regular wrapper around the same `unwrapped` input. I also think the duplicated mod injection should move into a shared helper, with platform-specific resource paths supplied explicitly
