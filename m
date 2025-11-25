From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nix-prefetch-pijul:_always_output_=E2=80=9Cstat?= =?utf-8?q?e=E2=80=9D_(Pijul=E2=80=99s_stable_reference)?=
Date: Tue, 25 Nov 2025 06:41:34 +0000
Message-ID: <462758.rc2558724295@nixpkgs.nixlore.dev>
In-Reply-To: <462758.rc2557112160@nixpkgs.nixlore.dev>
References: <462758@nixpkgs.nixlore.dev> <462758.rc2557112160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462758#discussion_r2558724295
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/nix-prefetch-pijul b/pkgs/build-support/fetchpijul/nix-prefetch-pijul
> @@ -100,6 +100,11 @@ if [ -z "$final_path" ]; then
>  
>  	cd "$tmp_clone"
>  	pijul clone $clone_args "$remote" "$name"
> +	# State is a stable reference for the patchset — regardless of patch
> +	# order — so it’s value would be useful to other scripts
> +	if [ -z "$state" ]; then
> +		state="$(pijul log --repository "$tmp_clone/$name" --state --limit 1 | grep "State:" | cut -d" " -f2 | tr -d "[:space:]")"

AWK is a bigger dependency, but I had a WIP of extending this script to support the ISO8601 date of the state as well which would require AWK since the current dates have spaces where `grep` + `cut` doesn’t cut it.
