From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: set meta.{position,license,teams,identifiers.cpeParts}
Date: Tue, 21 Apr 2026 21:39:17 +0000
Message-ID: <512181.rc3120444837@nixpkgs.nixlore.dev>
In-Reply-To: <512181.rc3120399433@nixpkgs.nixlore.dev>
References: <512181@nixpkgs.nixlore.dev> <512181.rc3120399433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512181#discussion_r3120444837
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -162,10 +162,15 @@ let
> [...]
> +      meta =
> +        let
> +          pos = builtins.unsafeGetAttrPos "name" argsStdenv;
> +        in
> +        {
> +          description = "The default build environment for Unix packages in Nixpkgs";
> +          platforms = lib.platforms.all;
> +          position = "${pos.file}:${toString pos.line}";

Oh yes, we could do that. That makes complete sense to me.
