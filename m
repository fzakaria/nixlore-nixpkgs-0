From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf,autoPatchelfHook: sort library walks for determinism
Date: Mon, 31 Aug 2026 22:36:30 +0000
Message-ID: <556272.rc3899028888@nixpkgs.nixlore.dev>
In-Reply-To: <556272.patch.3c25e69ca86c@nixpkgs.nixlore.dev>
References: <556272@nixpkgs.nixlore.dev> <556272.patch.3c25e69ca86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556272#discussion_r3899028888
X-GitHub-Login: layus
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

The comment should really be attached to this line, not the whole block.
See https://superuser.com/a/999190 on ways to do that.
