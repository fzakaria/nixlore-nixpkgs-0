From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf,autoPatchelfHook: sort library walks for determinism
Date: Wed, 04 Nov 2026 03:55:23 +0000
Message-ID: <556272.rc4463394326@nixpkgs.nixlore.dev>
In-Reply-To: <556272.rc3899028888@nixpkgs.nixlore.dev>
References: <556272@nixpkgs.nixlore.dev> <556272.rc3899028888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556272#discussion_r4463394326
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh b/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh
> @@ -28,13 +28,14 @@ addAutoPatchelfSearchPath() {
> [...]
>      local dir=
>      while IFS= read -r -d '' dir; do
>          extraAutoPatchelfLibs+=("$dir")
>      done <  <(find "$@" "${findOpts[@]}" \! -type d \
>              \( -name '*.so' -o -name '*.so.*' \) -print0 \
>              | sed -z 's#/[^/]*$##' \
> -            | uniq -z
> +            | LC_ALL=C sort -z -u

Done.
