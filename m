From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nix-prefetch-pijul:_always_output_=E2=80=9Cstat?= =?utf-8?q?e=E2=80=9D_(Pijul=E2=80=99s_stable_reference)?=
Date: Mon, 24 Nov 2025 14:03:04 +0000
Message-ID: <462758.rc2556412739@nixpkgs.nixlore.dev>
In-Reply-To: <462758.patch.e4c95117d999@nixpkgs.nixlore.dev>
References: <462758@nixpkgs.nixlore.dev> <462758.patch.e4c95117d999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462758#discussion_r2556412739
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/nix-prefetch-pijul b/pkgs/build-support/fetchpijul/nix-prefetch-pijul
> @@ -125,10 +130,8 @@ EOF
>  if [ -n "$change" ]; then cat <<EOF
>  	"change": "$(json_escape "$change")",
>  EOF
> -elif [ -n "$state" ]; then cat <<EOF
> -	"state": "$(json_escape "$state")",
> -EOF
>  fi; cat <<EOF
> +	"state": $(json_escape "$state"),

Yes, the straight quotation marks should be dropped here… see (& possibly review/merge plz): https://github.com/NixOS/nixpkgs/pull/464584
