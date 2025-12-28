From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_bpftune:_0-unstable-2025-03-20_=E2=86=92_0.4-2?=
Date: Sun, 28 Dec 2025 05:27:38 +0000
Message-ID: <473980.rc2649488671@nixpkgs.nixlore.dev>
In-Reply-To: <473980.patch.166659fc206f@nixpkgs.nixlore.dev>
References: <473980@nixpkgs.nixlore.dev> <473980.patch.166659fc206f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473980#discussion_r2649488671
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpftune/package.nix b/pkgs/by-name/bp/bpftune/package.nix
> @@ -14,24 +14,29 @@
> [...]
>        --replace-fail /usr/sbin/bpftune "$out/bin/bpftune"
> -    substituteInPlace src/libbpftune.c \
> -      --replace-fail /lib/modules /run/booted-system/kernel-modules/lib/modules
> +
> +    if grep -q "/lib/modules" src/libbpftune.c; then
> +      substituteInPlace src/libbpftune.c \
> +        --replace-fail /lib/modules /run/booted-system/kernel-modules/lib/modules
> +    fi

You either keep it or remove it, we don't keep multiple versions in tree
