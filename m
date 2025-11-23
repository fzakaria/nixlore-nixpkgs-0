From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.78 -> 1.0.104
Date: Sun, 23 Nov 2025 14:58:44 +0000
Message-ID: <460710.rc2554133819@nixpkgs.nixlore.dev>
In-Reply-To: <460710.patch.27d49dfeb41c@nixpkgs.nixlore.dev>
References: <460710@nixpkgs.nixlore.dev> <460710.patch.27d49dfeb41c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460710#discussion_r2554133819
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -43,35 +42,51 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> 
>      installPhase = ''
>        runHook preInstall
> 
> -      mkdir -p $out/node_modules
> -      cp -R ./node_modules $out
> +      mkdir -p $out
> +      while IFS= read -r dir; do

This while-loop being fed a process substitution (from the end) stood out to me 😅

I think (not tested) it should be equivalent to
```
rsync -av --exclude=node_modules . "$out/"
```
An explanatory comment for future maintainers on why this is needed would be good too.
