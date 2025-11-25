From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0.2.12 -> 0.2.13
Date: Tue, 25 Nov 2025 08:54:24 +0000
Message-ID: <464519.rc2559115116@nixpkgs.nixlore.dev>
In-Reply-To: <464519.patch.25160e420150@nixpkgs.nixlore.dev>
References: <464519@nixpkgs.nixlore.dev> <464519.patch.25160e420150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464519#discussion_r2559115116
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/naja/package.nix b/pkgs/by-name/na/naja/package.nix
> @@ -93,6 +93,18 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = true;
>  
> +  # Disable Darwin failing tests (SIGTRAP)
> +  GTEST_FILTER = lib.optionalString stdenv.hostPlatform.isDarwin "-${

```suggestion
  env.GTEST_FILTER = lib.optionalString stdenv.hostPlatform.isDarwin "-${
```
