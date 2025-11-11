From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Tue, 11 Nov 2025 23:24:42 +0000
Message-ID: <458502.rc2516137122@nixpkgs.nixlore.dev>
In-Reply-To: <458502.patch.115098a4621a@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.patch.115098a4621a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2516137122
X-GitHub-Login: MattSturgeon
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

You can replace `getAttr` with `foo.${bar}`, which is usually simpler.

Here, that'd be:

```suggestion
      byteToEscapedHex = byte: "\\x${byteToHexTable.${byte}}";
```
Or:
```suggestion
      byteToEscapedHex = byte: "\\x" + byteToHexTable.${byte};
```
