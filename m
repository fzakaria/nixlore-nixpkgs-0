From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Fri, 05 Dec 2025 14:44:44 +0000
Message-ID: <458502.rc2592938020@nixpkgs.nixlore.dev>
In-Reply-To: <458502.rc2516108272@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.rc2516108272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2592938020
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

> To avoid needing to name each intermediate step, this file would benefit from replacing its `let in` with a `lib.pipe`.

This was a surprising thing to read. I often include let-expressions when they really aren’t needed so that I can give names to intermediate steps. I add names to intermediate steps in order to try and make my code easier to understand. From your perspective, why would it be good to avoid giving names to intermediate steps?

> Even if you prefer not to use `lib.pipe`, inlining would simplify:

OK, done.
