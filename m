From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Fri, 05 Dec 2025 14:44:07 +0000
Message-ID: <458502.rc2592936226@nixpkgs.nixlore.dev>
In-Reply-To: <458502.rc2516097137@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.rc2516097137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2592936226
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/byte-to-hex-table/default.nix b/lib/byte-to-hex-table/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  # Generate a two-digit hex string from a number (0-255).
> +  toHex =
> +    n:
> +    let
> +      high = n / 16;
> +      low = n - (high * 16);
> +    in
> +    builtins.elemAt hexDigits high + builtins.elemAt hexDigits low;

I just pushed a new version of this pull request that uses `lib.trivial.toHexString`. The new version of this pull request also renames the `toHex` function to `toTwoDigitHexString` in order to highlight the difference between that function and `lib.trivial.toHexString`. That being said, I wasn’t able to find a place to use `lib.trivial.fromHexString`. What did you have in mind for `lib.trivial.fromHexString`?
