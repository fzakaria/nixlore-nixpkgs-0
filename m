From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_bpftune:_0-unstable-2025-03-20_=E2=86=92_0.4-2?=
Date: Fri, 26 Dec 2025 20:57:21 +0000
Message-ID: <473980.rc2648662784@nixpkgs.nixlore.dev>
In-Reply-To: <473980.patch.166659fc206f@nixpkgs.nixlore.dev>
References: <473980@nixpkgs.nixlore.dev> <473980.patch.166659fc206f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473980#discussion_r2648662784
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpftune/package.nix b/pkgs/by-name/bp/bpftune/package.nix
> @@ -14,24 +14,29 @@
> [...]
> -    hash = "sha256-TQ8WaGvMcvyeZC4B9gSjJ2k5NOxpTaV4n7Qi36aA78Q=";
> +    rev = "0.4-2";
> +    hash = "sha256-clfR2nZKB9ztfUEw+znr9/Rdefv4K+mTeRCSBLIBmVY=";
>    };
>  
> +  # Only run this patch if /lib/modules exists
> +  # because older versions hardcoded that path
> +  # but in 0.4-2 the code no longer uses it

We don't have to keep the derivation compatible with older versions.
