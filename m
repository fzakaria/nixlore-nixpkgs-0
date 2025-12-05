From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Fri, 05 Dec 2025 14:47:01 +0000
Message-ID: <458502.rc2592945241@nixpkgs.nixlore.dev>
In-Reply-To: <458502.rc2516137122@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.rc2516137122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2592945241
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1467,6 +1467,73 @@ rec {
> [...]
> +
> +    :::
> +  */
> +  escapePythonBytes =
> +    s:
> +    let
> +      byteToHexTable = import ./byte-to-hex-table;
> +      byteToEscapedHex = byte: "\\x${builtins.getAttr byte byteToHexTable}";

I opted to incorporate the second suggestion into this pull request. I chose the second suggestion because it looks easier to understand to me.
