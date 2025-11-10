From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Mon, 10 Nov 2025 13:22:34 +0000
Message-ID: <458502.rc2510560165@nixpkgs.nixlore.dev>
In-Reply-To: <458502.rc2491818775@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.rc2491818775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2510560165
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1467,6 +1467,73 @@ rec {
> [...]
> +    ```
> +
> +    :::
> +  */
> +  escapePythonBytes =
> +    s:
> +    let
> +      byteToHexTable = import ./byte-to-hex-table lib;

That code looks a lot better than what I had originally wrote. I incorporated your commit into this pull request with a few changes:

- I moved `all-bytes-except-null.bin` from `lib/tests/python/all-bytes-except-null.bin` to `lib/byte-to-hex-table/all-bytes-except-null.bin` because that file is now used by more than just the tests. I also moved `lib/byte-to-hex-table.nix` to `lib/byte-to-hex-table/default.nix` so that it’s next to `all-bytes-except-null.bin`.
- I changed the comment at the top of the file that generates the byte to hex table so that it says “(as single-byte strings)” instead of “(as single-character strings)”. Some of the of the strings do indeed contain a single character (example: the `0x41` string is the character “A”) but some of them don’t contain any characters at all (example: the `0xFF` string doesn’t contain any characters because it’s not valid UTF-8).
- Similarly, I changed the comment “Split the string into individual characters” to “Split the string into individual bytes”, and I changed the comment “Create attribute set mapping each byte character to its hex representation” to “Create attribute set mapping each byte to its hex representation”.
- I also added periods to the ends of some comments that were missing periods.
- I ran `nix-shell --run treefmt`.

What do you think about the changes that I made to your suggestion?
