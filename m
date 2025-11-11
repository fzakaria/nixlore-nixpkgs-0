From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Tue, 11 Nov 2025 23:12:20 +0000
Message-ID: <458502.rc2516108272@nixpkgs.nixlore.dev>
In-Reply-To: <458502.patch.0a1256c09cbd@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.patch.0a1256c09cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2516108272
X-GitHub-Login: MattSturgeon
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

To avoid needing to name each intermediate step, this file would benefit from replacing its `let in` with a `lib.pipe`.

Even if you prefer not to use `lib.pipe`, inlining would simplify:

```suggestion
  allBytes = builtins.readFile ./all-bytes-except-null.bin;
```
