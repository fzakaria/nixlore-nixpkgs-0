From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf & patchelf: add options to generate relative RPATHs ($ORIGIN)
Date: Mon, 07 Sep 2026 08:13:35 +0000
Message-ID: <534339.rc3947760428@nixpkgs.nixlore.dev>
In-Reply-To: <534339.patch.4e50dd1ce882@nixpkgs.nixlore.dev>
References: <534339@nixpkgs.nixlore.dev> <534339.patch.4e50dd1ce882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534339#discussion_r3947760428
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/setup-hook.sh b/pkgs/development/tools/misc/patchelf/setup-hook.sh
> @@ -16,5 +16,39 @@ patchELF() {
> [...]
> +                local store_path="${NIX_STORE:-/nix/store}"
> +                local new_rpath=""
> +                local r
> +                local rpath_arr
> +                # Split by ':'
> +                IFS=':' read -r -a rpath_arr <<< "$rpath"
> +                for r in "${rpath_arr[@]}"; do
> +                    # Only convert to relative if both the binary and the dependency are in the store

How could they not be in the store ? You mean, if they are absolute (and in the store) ?
