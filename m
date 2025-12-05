From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Fri, 05 Dec 2025 14:44:23 +0000
Message-ID: <458502.rc2592936923@nixpkgs.nixlore.dev>
In-Reply-To: <458502.rc2516100489@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.rc2516100489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2592936923
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/byte-to-hex-table/default.nix b/lib/byte-to-hex-table/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  # This is necessary because Nix doesn't provide a way to construct arbitrary
> +  # byte values programmatically - we can only work with strings that come from
> +  # external sources (files, environment variables, etc.).
> +  allBytesFile = ./all-bytes-except-null.bin;
> +  allBytes = builtins.readFile allBytesFile;
> +
> +  # Split the string into individual bytes.
> +  byteList = builtins.genList (i: builtins.substring i 1 allBytes) (builtins.stringLength allBytes);

Done.
