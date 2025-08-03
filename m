From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jsonschema-cli: don't use pname in src and switch to finalAttrs
Date: Sun, 03 Aug 2025 15:45:58 +0000
Message-ID: <430674.c3148505564@nixpkgs.nixlore.dev>
In-Reply-To: <430674@nixpkgs.nixlore.dev>
References: <430674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430674#issuecomment-3148505564
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[treefmt CI failure](https://github.com/NixOS/nixpkgs/actions/runs/16706679373/job/47285789036?pr=430674) seems related to https://github.com/NixOS/nixpkgs/pull/430675

```
       (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isArmv7))
       {
         JEMALLOC_SYS_WITH_LG_PAGE = 16;
error: Cannot build '/nix/store/gxx4y2k5svfhh7g3n6nnjsvc0sr8c9dx-treefmt-check.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/88py25vidji3cc0lg2irx78j3s1bszki-treefmt-check
       Last 25 log lines:
       > --- a/pkgs/by-name/st/stalwart-mail/package.nix
       > +++ b/pkgs/by-name/st/stalwart-mail/package.nix
       > @@ -59,14 +59,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
       >    ++ lib.optionals withFoundationdb [ "foundationdb" ]
       >    ++ lib.optionals stalwartEnterprise [ "enterprise" ];
       >  
       > -  env =
       > -    {
       > -      OPENSSL_NO_VENDOR = true;
       > -      ZSTD_SYS_USE_PKG_CONFIG = true;
       > -      ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
       > -      ROCKSDB_LIB_DIR = "${rocksdb}/lib";
       > -    }
       > -    // lib.optionalAttrs
       > +  env = {
       > +    OPENSSL_NO_VENDOR = true;
       > +    ZSTD_SYS_USE_PKG_CONFIG = true;
       > +    ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
       > +    ROCKSDB_LIB_DIR = "${rocksdb}/lib";
       > +  }
       > +  //
       > +    lib.optionalAttrs
       >        (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isArmv7))
       >        {
       >          JEMALLOC_SYS_WITH_LG_PAGE = 16;
       For full logs, run:
         nix log /nix/store/gxx4y2k5svfhh7g3n6nnjsvc0sr8c9dx-treefmt-check.drv
Some files are not properly formatted
Please format them by going to the Nixpkgs root directory and running one of:
  nix-shell --run treefmt
  nix develop --command treefmt
  nix fmt
Make sure your branch is up to date with master; rebase if not.
If you're having trouble, please ping @NixOS/nix-formatting
Error: Process completed with exit code 1.
```
