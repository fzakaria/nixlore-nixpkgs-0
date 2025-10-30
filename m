From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] warp-plus: 1.2.6-unstable-2025-09-13 -> 1.2.6-unstable-2025-10-28
Date: Thu, 30 Oct 2025 21:06:21 +0000
Message-ID: <456918.rc2479519066@nixpkgs.nixlore.dev>
In-Reply-To: <456918.rc2479429015@nixpkgs.nixlore.dev>
References: <456918@nixpkgs.nixlore.dev> <456918.rc2479429015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456918#discussion_r2479519066
X-GitHub-Login: phanirithvij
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

They do reduce the binary size somewhat. like for eg. issue2md package before removing `-s -w` ldflags was 6027224 bytes, after removing these flags its 6523272. increased by around 8%

So overall, for all the go binaries in nixpkgs the savings will not be negligible with these flags enabled.
