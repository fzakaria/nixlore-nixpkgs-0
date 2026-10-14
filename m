From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Wed, 14 Oct 2026 18:47:20 +0000
Message-ID: <573885.rc4274884571@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.f9b059f43ce8@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.f9b059f43ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4274884571
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocmlir/default.nix b/pkgs/development/rocm-modules/rocmlir/default.nix
> @@ -53,9 +53,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # ROCm 10.1's AMDMIGraphX requirements.txt pins
> +    # `ROCm/rocmlirTriton@release/rocm-rel-10.1` (-DBUILD_FAT_LIBROCKCOMPILER=On
> +    # -DLLVM_INCLUDE_TESTS=Off ...), which replaces the old ROCm/rocMLIR repo. It
> +    # has no ROCm 10.x tag, so track that branch's head commit; `version` above
> +    # is the ROCm-set version. passthru.updateScript (page = "tags") cannot bump
> +    # this until rocmlirTriton publishes a rocm-10.x tag.
> +    repo = "rocmlirTriton";
> +    rev = "f347064fea12aa0ab325e1244b65766652a2530c";

https://github.com/ROCm/AMDMIGraphX/blob/rocm-10.1/requirements.txt#L33

Migraphx pins a different tag. From the looks of it there just a non-standard tag happening.
