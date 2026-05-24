From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultrastardx: on darwin
Date: Sun, 24 May 2026 11:01:32 +0000
Message-ID: <521960.rc3294307610@nixpkgs.nixlore.dev>
In-Reply-To: <521960.rc3274984024@nixpkgs.nixlore.dev>
References: <521960@nixpkgs.nixlore.dev> <521960.rc3274984024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521960#discussion_r3294307610
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultrastardx/package.nix b/pkgs/by-name/ul/ultrastardx/package.nix
> @@ -54,25 +57,61 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  patches = [
> +    # FPC 3.2.4 Darwin: USkins.pas <-> UIni.pas form a circular implementation-uses
> +    # dependency; UIni re-exports UCommon's symbols through its own interface, so the
> +    # unqualified TUTF8StringDynArray in the method implementation resolves to a
> +    # different type node than the one stored in the class interface declaration.
> +    ./fpc324-out-param-fix.patch
> +  ];
> +

Can you link to https://github.com/UltraStar-Deluxe/USDX/pull/1315 in the comment? Something like:
```
# TODO: Remove when https://github.com/UltraStar-Deluxe/USDX/pull/1315 is merged and released
```
