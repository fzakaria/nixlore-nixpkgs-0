From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfel: 1.3.2 -> 1.3.3
Date: Sun, 31 Aug 2025 23:19:58 +0000
Message-ID: <437849.rc2312669696@nixpkgs.nixlore.dev>
In-Reply-To: <437849.patch.101dda374a40@nixpkgs.nixlore.dev>
References: <437849@nixpkgs.nixlore.dev> <437849.patch.101dda374a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437849#discussion_r2312669696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfel/package.nix b/pkgs/by-name/xf/xfel/package.nix
> @@ -8,24 +8,26 @@
> [...]
> +    hash = "sha256-5Io2qOIeGovDpbxSlmqtGMrGMxUjMu/e1304euTEtJc=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace-fail "/usr/local" "$out" \
> +      --replace-fail "/etc" "$out/etc" \
> +      --replace-fail "/usr/share" "$out/share"

Hand written Makefiles aka they are most certainly wrong when doing cross...
