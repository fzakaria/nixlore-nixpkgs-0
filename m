From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] minimal-bootstrap: various fixes to binutils, gcc and libc's
Date: Wed, 02 Dec 2026 04:27:11 +0000
Message-ID: <594495.rc4764735265@nixpkgs.nixlore.dev>
In-Reply-To: <594495.patch.3b0140ce5748@nixpkgs.nixlore.dev>
References: <594495@nixpkgs.nixlore.dev> <594495.patch.3b0140ce5748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594495#discussion_r4764735265
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
> @@ -41,10 +42,12 @@ let
>  
>    configureFlags = [
>      # otherwise the binary links dynamically and pulls gcc into the closure
> +    "CFLAGS=-Wno-discarded-qualifiers"
>      "LDFLAGS=--static"

Setting `CFLAGS` here replaces configure’s default `-g -O2`, so native binutils builds also lose optimization. We should preserve the defaults and scope the flag workaround to the specific affected combination.
