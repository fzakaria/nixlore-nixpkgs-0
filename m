From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkFont: init builder (also migrate fonts as proof-of-concept)
Date: Sun, 25 Jan 2026 18:52:03 +0000
Message-ID: <483493.rc2725821380@nixpkgs.nixlore.dev>
In-Reply-To: <483493.patch.a553f0af7a83@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev> <483493.patch.a553f0af7a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493#discussion_r2725821380
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkfont/default.nix b/pkgs/build-support/mkfont/default.nix
> @@ -0,0 +1,48 @@
> +{ lib, stdenvNoCC }:
> +
> +attrsArg:
> +
> +stdenvNoCC.mkDerivation (
> +  finalAttrs:

This should really use `lib.extendMkDerivation`
You can see exaples scattered around nixpkgs if you grep. Or here
https://github.com/RossSmyth/press/blob/main/src/buildTypstDocument.nix
