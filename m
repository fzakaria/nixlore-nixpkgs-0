From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cc-wrapper,bintools-wrapper}: drop pie hardening flag
Date: Sat, 13 Sep 2025 21:42:19 +0000
Message-ID: <442510.rc2346970109@nixpkgs.nixlore.dev>
In-Reply-To: <442510@nixpkgs.nixlore.dev>
References: <442510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442510#discussion_r2346970109
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.24.nix b/pkgs/development/compilers/go/1.24.nix
> @@ -81,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
>    GO386 = "softfloat"; # from Arch: don't assume sse2 on i686
>    # Wasi does not support CGO
>    CGO_ENABLED = if stdenv.targetPlatform.isWasi then 0 else 1;
> +  GO_EXTLINK_ENABLED = if stdenv.targetPlatform.isPower64 then 0 else 1;

Prolly only on big-endian 64-bit POWER? `ppc64le` might be abit better supported since it's abit more relevant, untested though.

```suggestion
  GO_EXTLINK_ENABLED =
    if (stdenv.targetPlatform.isPower64 && stdenv.targetPlatform.isBigEndian) then 0 else 1;
```

(same goes for `go_1_25`)
