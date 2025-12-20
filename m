From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper-sws-extension: enable Groove data, move darwin src
Date: Sat, 20 Dec 2025 21:52:24 +0000
Message-ID: <465495.rc2637392538@nixpkgs.nixlore.dev>
In-Reply-To: <465495.patch.4e520db53a7e@nixpkgs.nixlore.dev>
References: <465495@nixpkgs.nixlore.dev> <465495.patch.4e520db53a7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465495#discussion_r2637392538
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaper-sws-extension/linux.nix b/pkgs/by-name/re/reaper-sws-extension/linux.nix
> @@ -36,4 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    buildInputs = [ gtk3 ];
>  
> +  installPhase = ''
> +    runHook preInstall
> +    # This is excluded from the standard build for some reason, but we want this
> +    cmake --install . --component grooves
> +    runHook postInstall
> +  '';

I think this doesn't install the `Scripts` and `UserPlugins` directories.

I tried it in postInstall and it installs all 3 directories:
```suggestion
  postInstall = ''
    # This is excluded from the standard build for some reason, but we want this
      cmake --install . --component grooves
  '';
```
