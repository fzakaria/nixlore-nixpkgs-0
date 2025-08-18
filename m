From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zero-cache: init
Date: Mon, 18 Aug 2025 02:36:58 +0000
Message-ID: <433873.rc2281173013@nixpkgs.nixlore.dev>
In-Reply-To: <433873.patch.23e807a074d6@nixpkgs.nixlore.dev>
References: <433873@nixpkgs.nixlore.dev> <433873.patch.23e807a074d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433873#discussion_r2281173013
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/zero-cache.nix b/nixos/modules/services/databases/zero-cache.nix
> @@ -0,0 +1,81 @@
> [...]
> +  zero-cache = pkgs.stdenv.mkDerivation rec {
> +    name = "zero-cache";
> +    src = pkgs.fetchFromGitHub {
> +      owner = "rocicorp";
> +      repo = "mono";
> +      rev = "zero/v0.23.2025081401";
> +      hash = "sha256-NQcG/vnfUmle/6eNXXmnMqzNvniK8R/mO5RYdMX9pnE=";
> +    };

When you move this derivation to `pkgs/`, you will need an appropriate `meta` attribute set. See the [Nixpkgs Documentation](https://nixos.org/manual/nixpkgs/unstable/#chap-meta) for the necessary keys.
