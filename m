From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Wed, 07 Jan 2026 14:43:01 +0000
Message-ID: <458502.rc2668739497@nixpkgs.nixlore.dev>
In-Reply-To: <458502.rc2516108272@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.rc2516108272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2668739497
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/byte-to-hex-table/default.nix b/lib/byte-to-hex-table/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  # Create a string containing all bytes from 0x01 to 0xFF.
> +  # We do this by reading a pre-generated binary file that contains all these bytes.
> +  # This is necessary because Nix doesn't provide a way to construct arbitrary
> +  # byte values programmatically - we can only work with strings that come from
> +  # external sources (files, environment variables, etc.).
> +  allBytesFile = ./all-bytes-except-null.bin;
> +  allBytes = builtins.readFile allBytesFile;

That makes sense. I just pushed a new version of this pull request that gets rid of `stringItemTableAttrs`. How do you think the code looks now?
