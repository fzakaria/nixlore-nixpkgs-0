From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtk: 1.2.1 -> 1.3.0
Date: Tue, 08 Dec 2026 14:14:02 +0000
Message-ID: <597967.rc4842069545@nixpkgs.nixlore.dev>
In-Reply-To: <597967.rc4830823977@nixpkgs.nixlore.dev>
References: <597967@nixpkgs.nixlore.dev> <597967.rc4830823977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597967#discussion_r4842069545
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtk/package.nix b/pkgs/by-name/rt/rtk/package.nix
> @@ -16,19 +17,21 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-X1TkZyG/aYEhUeQmpxEG/rXi1iUCFkxSNc7iD1ZGCy8=";
> +  cargoHash = "sha256-rom7Axo1S0J8mqddO3K5qZdzlyBFKTVmkzXeZzLA1qU=";
>  
>    postPatch = ''
> +    substituteInPlace tests/exec_equivalence_test.rs \
> +      --replace-fail '#!/usr/bin/env bash' '#!${stdenv.shell}'

Ok got it, thanks
