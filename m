From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: downgrade highs to 1.10.0 again
Date: Mon, 10 Nov 2025 13:52:03 +0000
Message-ID: <459833.rc2510662914@nixpkgs.nixlore.dev>
In-Reply-To: <459833.rc2507099033@nixpkgs.nixlore.dev>
References: <459833@nixpkgs.nixlore.dev> <459833.rc2507099033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459833#discussion_r2510662914
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
> @@ -35,6 +35,25 @@ let
>    python-protobuf = python3.pkgs.protobuf5.override { inherit protobuf; };
>    pybind11-protobuf = python3.pkgs.pybind11-protobuf.override { protobuf_29 = protobuf; };
>  
> +  # local revert of 58daf511687f191829238fc7f571e08dc9dedf56,
> +  # working around https://github.com/google/or-tools/issues/4911
> +  _highs = highs.overrideAttrs (old: rec {

addressed this in https://github.com/NixOS/nixpkgs/pull/458786.
