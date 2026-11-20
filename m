From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codediff: init at 0.28.1
Date: Fri, 20 Nov 2026 10:23:25 +0000
Message-ID: <590580.rc4641275909@nixpkgs.nixlore.dev>
In-Reply-To: <590580.rc4641157735@nixpkgs.nixlore.dev>
References: <590580@nixpkgs.nixlore.dev> <590580.rc4641157735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590580#discussion_r4641275909
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codediff/package.nix b/pkgs/by-name/co/codediff/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +}:
> +
> +let
> +  stdenv = if withMold then useMoldLinker clangStdenv else clangStdenv;
> +in
> +rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
> +  pname = "codediff";
> +  version = "0.28.1";

You want me to move `__structedAttrs` below the version ? 

it's already set at the end of the derivation
