From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSEnv to fix krisp
Date: Sat, 25 Jul 2026 16:32:12 +0000
Message-ID: <544831.c5079275178@nixpkgs.nixlore.dev>
In-Reply-To: <544831@nixpkgs.nixlore.dev>
References: <544831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544831#issuecomment-5079275178
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this version solves the override issue yet though

On Linux, the outer derivation explicitly uses `stageModules` when constructing the inner application, but arbitrary attributes passed through `overrideAttrs` are not applied to that application. In particular, the `postFixup` from the https://github.com/NixOS/nixpkgs/pull/538735 use case is added to the outer FHS derivation, whose build does not execute that hook. On Darwin, `overrideAttrs` still applies directly to the application derivation

Replacing the entire `unwrapped` derivation through the outer Linux `overrideAttrs` does work, and the replacement can carry its own `stageModules` and `postFixup`. However, `unwrapped` is only exposed on Linux and is not an argument to the package function, so this does not work:

```nix
pkgs.discord.override {
  unwrapped = pkgs.discord.unwrapped.overrideAttrs {
    stageModules = myStageModules;
    postFixup = myPostFixup;
  };
}
```

I think the package function should accept `unwrapped ? null`, resolve `null` to the platform-specific application derivation, and expose the selected derivation as `passthru.unwrapped` on both platforms. Linux can place it in the FHS environment while Darwin can return it directly. The platform implementations can remain completely different; only the override interface needs to be shared

Using a package argument for this also does not require https://github.com/NixOS/nixpkgs/pull/498806 merely to replace the inner application. Overriding the argument re-evaluates the package function and constructs the FHS wrapper with the replacement. I tested that with the current `buildFHSEnv`

I also don't think `useFHSEnv = false` should return the unpatched upstream application. Its executable still requests `/lib64/ld-linux-x86-64.so.2`, which is absent on a standard NixOS, so disabling the FHS environment does not produce a runnable package. My preference is still to keep the working `autoPatchelf` implementation as `discord` and introduce the FHS implementation as `discord-fhs` first. Once Krisp and the remaining functionality have been tested on NixOS, promoting it to `discord` would be much easier to justify
