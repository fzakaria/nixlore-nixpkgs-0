From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: Fix signing on Darwin
Date: Tue, 07 Apr 2026 01:01:44 +0000
Message-ID: <507139.rc3042379901@nixpkgs.nixlore.dev>
In-Reply-To: <507139.patch.62a495430046@nixpkgs.nixlore.dev>
References: <507139@nixpkgs.nixlore.dev> <507139.patch.62a495430046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507139#discussion_r3042379901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
> @@ -39,7 +39,37 @@ stdenv.mkDerivation {
>      substituteInPlace "$indexJs" --replace-quiet "'/Applications'" "'/'"
>  
>      # Re-sign the app bundle after patching, otherwise macOS reports it as damaged
> -    codesign --force --deep --sign - "$out/Applications/LM Studio.app"
> +    # This fix here is adapted from work by @rcambrj suggested here:
> +    # https://github.com/NixOS/nixpkgs/issues/503315#issuecomment-4189079613
> +

```suggestion

```
