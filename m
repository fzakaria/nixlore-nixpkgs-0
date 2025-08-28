From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: add runHook to installPhase
Date: Thu, 28 Aug 2025 12:00:22 +0000
Message-ID: <437576.rc2307188578@nixpkgs.nixlore.dev>
In-Reply-To: <437576.rc2305261078@nixpkgs.nixlore.dev>
References: <437576@nixpkgs.nixlore.dev> <437576.rc2305261078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437576#discussion_r2307188578
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
> @@ -64,6 +64,8 @@ buildDotnetModule rec {
>    doCheck = true;
>  
>    installPhase = ''
> +    runHook preInstall
> +
>      dotnetProjectFiles=(ArchiSteamFarm)
>  
>      # A mutable path, with this directory tree must be set. By default, this would point at the nix store causing errors.

Barring something horrific like running it in a subshell and clearing the hooks, I can think of a couple of options:

- make it so you can run the dotnet install code without running the hooks (e.g. splitting `dotnetInstall` from `dotnetInstallPhase`)
- change it back to calling `dotnet` directly

It feels wrong to call a `Phase` function like this inside another phase, but I had a look around and there are actually a surprising number of places that do something similar.  Take this example from `dorion`:

```
  configurePhase = ''
    runHook preConfigure

    cmakeConfigurePhase
    pnpmConfigHook

    runHook postConfigure
  '';
  
[...]

cmakeConfigurePhase() {
    runHook preConfigure
    [...]
    runHook postConfigure
}

[...]

postConfigureHooks+=(pnpmConfigHook)
```

If I'm reading that right, it'll actually call `pnpmConfigHook` three times.

I guess the first option above would look like:

```
dotnetInstall() {
  [...]
}

dotnetInstallPhase() {
  runHooks preInstall
  dotnetInstall
  runHooks postInstall
}

if [[ -z "${dontDotnetInstall-}" && -z "${installPhase-}" ]]; then
  installPhase=dotnetInstallPhase
fi
```

This seems like a lot of boilerplate, and I can't seem to find any similar examples.

Do you know of any good examples we could base a solution on?
