From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: add C-SKY (csky) cross-compilation support
Date: Wed, 15 Apr 2026 16:55:45 +0000
Message-ID: <510104.rc3088067960@nixpkgs.nixlore.dev>
In-Reply-To: <510104.rc3087729843@nixpkgs.nixlore.dev>
References: <510104@nixpkgs.nixlore.dev> <510104.rc3087729843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510104#discussion_r3088067960
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -1000,6 +1009,7 @@ rec {
>                gnuabi64 = abis.muslabi64;
>                gnuabielfv2 = abis.musl;
>                gnuabielfv1 = abis.musl;
> +              gnuabiv2 = abis.musl;

Yeah they're different. `gnuabielfv2` is the PowerPC 64-bit ELFv2 calling convention (`abi = "elfv2"`), while `gnuabiv2` is C-SKY's ABIv2 (`abi = "v2"`) for newer cores (ck807/ck810/ck860). They share the `*v2` suffix but the ABIs are unrelated and different, IIRC.
