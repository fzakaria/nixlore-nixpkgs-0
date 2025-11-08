From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckb-next: 0.6.2 -> 0.6.2-unstable-2025-09-25; Switch to Qt6
Date: Sat, 08 Nov 2025 18:31:02 +0000
Message-ID: <446679.rc2507058691@nixpkgs.nixlore.dev>
In-Reply-To: <446679.rc2507020116@nixpkgs.nixlore.dev>
References: <446679@nixpkgs.nixlore.dev> <446679.rc2507020116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446679#discussion_r2507058691
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
> @@ -12,24 +12,27 @@
> [...]
>  
> -stdenv.mkDerivation rec {
> -  version = "0.6.2";
> +let
> +  rev = "4bf942dba5e73c2778ef797b6b8dd6b0239aca9a";
> +in
> +stdenv.mkDerivation {
> +  version = "source-${builtins.substring 0 7 rev}";

Fixed, don't know how I missed that.
