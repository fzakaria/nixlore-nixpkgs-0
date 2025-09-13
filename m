From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Sat, 13 Sep 2025 16:55:21 +0000
Message-ID: <440963.rc2346840173@nixpkgs.nixlore.dev>
In-Reply-To: <440963.patch.b6fb3450ea19@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev> <440963.patch.b6fb3450ea19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#discussion_r2346840173
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
> @@ -13,35 +13,94 @@
> [...]
> +          preInstall = "";
> +          postPatch = ''
> +            # Fix gcc-13 build failures due to missing <cstdint> and
> +            # <system_error> includes, fixed upstyream sice 8.x
> +            sed -e '1i #include <cstdint>' -i db/compaction/compaction_iteration_stats.h
> +            sed -e '1i #include <cstdint>' -i table/block_based/data_block_hash_index.h
> +            sed -e '1i #include <cstdint>' -i util/string_util.h
> +            sed -e '1i #include <cstdint>' -i include/rocksdb/utilities/checkpoint.h

Have you tried `susbtituteInPlace ... --replace-fail` instead?
