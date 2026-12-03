From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipu7: update to support "media: i2c: cvs"
Date: Thu, 03 Dec 2026 09:30:24 +0000
Message-ID: <579785.rc4782556715@nixpkgs.nixlore.dev>
In-Reply-To: <579785.rc4762446460@nixpkgs.nixlore.dev>
References: <579785@nixpkgs.nixlore.dev> <579785.rc4762446460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579785#discussion_r4782556715
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipu7-camera-bins/package.nix b/pkgs/by-name/ip/ipu7-camera-bins/package.nix
> @@ -70,5 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
>        lib.maintainers.pseudocc
>      ];
>      platforms = [ "x86_64-linux" ];
> +    broken = lib.versionOlder stdenv.cc.libc.version "2.43";

I was using an overlay on top of 26.05 at that time:
```
nix-repl> pkgs.stdenv.cc.libc.version
"2.42"
```
Let me remove this line.
