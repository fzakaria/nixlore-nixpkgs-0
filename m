From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: fix build with gcc 16
Date: Fri, 20 Nov 2026 18:42:25 +0000
Message-ID: <590620.rc4646334337@nixpkgs.nixlore.dev>
In-Reply-To: <590620.patch.b84beb6dc528@nixpkgs.nixlore.dev>
References: <590620@nixpkgs.nixlore.dev> <590620.patch.b84beb6dc528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590620#discussion_r4646334337
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nano-wallet/package.nix b/pkgs/by-name/na/nano-wallet/package.nix
> @@ -34,6 +34,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> 
> +  # Fix gcc-16 build failures of the vendored rocksdb due to missing <cstdint>,
> +  # like pkgs/by-name/ro/rocksdb does for versions older than 10.4.2
> +  postPatch = ''
> +    sed -e '1i #include <cstdint>' -i submodules/rocksdb/db/blob/blob_file_meta.h
> +    sed -e '1i #include <cstdint>' -i submodules/rocksdb/include/rocksdb/sst_partitioner.h
> +    sed -e '1i #include <cstdint>' -i submodules/rocksdb/include/rocksdb/write_batch_base.h
> +    sed -e '1i #include <cstdint>' -i submodules/rocksdb/include/rocksdb/trace_record.h

If you want to, you can use one `sed` command with multiple paths at the end.
