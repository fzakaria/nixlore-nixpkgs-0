From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.DBI: fix gnu -> musl cross
Date: Thu, 16 Oct 2025 17:12:46 +0000
Message-ID: <452642.rc2436783579@nixpkgs.nixlore.dev>
In-Reply-To: <452642.rc2436725816@nixpkgs.nixlore.dev>
References: <452642@nixpkgs.nixlore.dev> <452642.rc2436725816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452642#discussion_r2436783579
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -9990,8 +9990,10 @@ with self;
> [...]
>      };
>  
> -    env = lib.optionalAttrs stdenv.cc.isGNU {
> -      NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
> +    env = {
> +      NIX_CFLAGS_COMPILE =
> +        lib.optionalString stdenv.cc.isGNU "-Wno-error=incompatible-pointer-types"
> +        + lib.optionalString stdenv.hostPlatform.isMusl " -Doff64_t=off_t";

`lib/perl5/5.40.0/aarch64-linux-thread-multi/CORE/proto.h` is where the error is emitted, so I'm not sure if this is an issue with perl itself, or not. I couldn't find any references to off64_t upstream at https://github.com/perl5-dbi/dbi

```
DBI-aarch64-linux> aarch64-unknown-linux-musl-clang -c   -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -O2   -DVERSION=\"1.647\" -DXS_VERSION=\"1.647\" -fPIC "-I/nix/store/xi08qryndrv2a2vih9s4n5kzfp8hzn9r-perl-5.40.0/lib/perl5/5.40.0/aarch64-linux-thread-multi/CORE"  -W -Wall -Wpointer-arith -Wbad-function-cast -Wno-comment -Wno-sign-compare -Wno-cast-qual Perl.c
DBI-aarch64-linux> In file included from Perl.xs:7:
DBI-aarch64-linux> In file included from ./DBIXS.h:24:
DBI-aarch64-linux> In file included from /nix/store/xi08qryndrv2a2vih9s4n5kzfp8hzn9r-perl-5.40.0/lib/perl5/5.40.0/aarch64-linux-thread-multi/CORE/perl.h:4496:
DBI-aarch64-linux> In file included from /nix/store/xi08qryndrv2a2vih9s4n5kzfp8hzn9r-perl-5.40.0/lib/perl5/5.40.0/aarch64-linux-thread-multi/CORE/iperlsys.h:50:
DBI-aarch64-linux> /nix/store/xi08qryndrv2a2vih9s4n5kzfp8hzn9r-perl-5.40.0/lib/perl5/5.40.0/aarch64-linux-thread-multi/CORE/perlio.h:252:15: error: unknown type name 'off64_t'; did you mean 'off_t'?
DBI-aarch64-linux>   252 | PERL_CALLCONV Off_t PerlIO_tell(PerlIO *);
DBI-aarch64-linux>       |               ^~~~~
DBI-aarch64-linux>       |               off_t
DBI-aarch64-linux> /nix/store/xi08qryndrv2a2vih9s4n5kzfp8hzn9r-perl-5.40.0/lib/perl5/5.40.0/aarch64-linux-thread-multi/CORE/perl.h:3358:22: note: expanded from macro 'Off_t'
DBI-aarch64-linux>  3358 | #       define Off_t off64_t
DBI-aarch64-linux>       |                      ^
DBI-aarch64-linux> /nix/store/09wrz4lqmc47s9vha6hipnhajs6gz82s-musl-aarch64-unknown-linux-musl-1.2.5-dev/include/bits/alltypes.h:170:16: note: 'off_t' declared here
DBI-aarch64-linux>   170 | typedef _Int64 off_t;
```
