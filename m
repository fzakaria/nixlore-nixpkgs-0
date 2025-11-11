From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Tue, 11 Nov 2025 23:04:15 +0000
Message-ID: <458502.rc2516097137@nixpkgs.nixlore.dev>
In-Reply-To: <458502.patch.0a1256c09cbd@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.patch.0a1256c09cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2516097137
X-GitHub-Login: MattSturgeon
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

Could we use `lib.toHexString` and `lib.fromHexString` here?
