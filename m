From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] warp-plus: 1.2.6-unstable-2025-09-13 -> 1.2.6-unstable-2025-10-28
Date: Fri, 31 Oct 2025 07:22:53 +0000
Message-ID: <456918.rc2480371032@nixpkgs.nixlore.dev>
In-Reply-To: <456918.rc2479429015@nixpkgs.nixlore.dev>
References: <456918@nixpkgs.nixlore.dev> <456918.rc2479429015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456918#discussion_r2480371032
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-plus/package.nix b/pkgs/by-name/wa/warp-plus/package.nix
> @@ -1,30 +1,32 @@
> [...]
> +    hash = "sha256-T0YTxQ7iciv5i7lw+bU00B6iYquzBwzYkAlOGZiKeWc=";
>    };
>  
>    vendorHash = "sha256-GmxiQk50iQoH2J/qUVvl9RBz6aIQp8RURqTzrl6NdCY=";
>  
>    ldflags = [
>      "-s"
>      "-w"

-w is implied by -s, you should drop it.
-s still has an effect over the stdenv stipping, so I'd suggest to leave it there. See https://github.com/NixOS/nixpkgs/issues/346380
