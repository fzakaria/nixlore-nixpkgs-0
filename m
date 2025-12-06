From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Sat, 06 Dec 2025 12:02:42 +0000
Message-ID: <458502.rc2594782323@nixpkgs.nixlore.dev>
In-Reply-To: <458502.rc2516114072@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.rc2516114072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2594782323
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/byte-to-hex-table/default.nix b/lib/byte-to-hex-table/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  byteList = builtins.genList (i: builtins.substring i 1 allBytes) (builtins.stringLength allBytes);
> +
> +  # Create attribute set mapping each byte to its hex representation.
> +  # We know the file contains bytes 0x01 through 0xFF in order.
> +  byteAttrs = builtins.genList (i: {
> +    name = builtins.elemAt byteList i;
> +    value = toHex (i + 1);
> +  }) 255;

I somehow missed that `name` should be `builtins.elemAt byteList i`. `genAttrs` will of course assign `name = i`, hence the issue.
