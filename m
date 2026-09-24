From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: replace get_generations with a shell-based approach
Date: Thu, 24 Sep 2026 09:22:46 +0000
Message-ID: <560972.rc4091977119@nixpkgs.nixlore.dev>
In-Reply-To: <560972.patch.76478e4db217@nixpkgs.nixlore.dev>
References: <560972@nixpkgs.nixlore.dev> <560972.patch.76478e4db217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560972#discussion_r4091977119
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/get_generations.sh b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/get_generations.sh
> @@ -0,0 +1,57 @@
> [...]
> +dir="${profile%/*}"
> +name="${profile##*/}"
> +
> +current="$(readlink "$profile")"
> +current="${current##*/}"
> +
> +for path in "$dir"/"$name"-*-link; do
> +  [ -L "$path" ] || continue

I think we should also skip anything that doesn't look like a generation, something like

```
  case "$id" in
    '' | *[!0-9]*) continue ;;
  esac
```

So anything that has an empty id, or an id that's not all digits, is skipped.
