From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Vendored OpenSSL libraries
Date: Mon, 05 Oct 2026 15:28:17 +0000
Message-ID: <570550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570550
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hx Tracking issue for packages that contain OpenSSL libraries. This is generally not ideal since they are vendored via submodules or something, and will be extremely out of date of security patches. It is generally a good idea to replace these vendored libraries with symlinks to the Nixpkgs built ones so that security patches are propogated to the packages.

Caveats:

This only tracks packages that are built via Hydra, so unfree packages cannot be tracked. There also may be certain sets of packages that are not tracked with nix-index. But the popular package sets are tracked.

## Packages

Create with `{ nix-locate -tr -tx --minimal /openssl.so; nix-locate -tr -tx --minimal /libssl.so; nix-locate -tr -tx --minimal /libcrypto.so; } | sort -u | uniq`

* [ ] archipelago.out: **3.0.2**
* [x] aws-lc.out: unknown
* [x] azure-sdk-for-cpp.openssl.out: 3.5.8
* [x] boringssl.out: unknown
* [x] chickenPackages_5.chickenEggs.openssl.out: 3.5.8
* [x] chickenPackages_6.chickenEggs.openssl.out: 3.5.8
* [ ] glamoroustoolkit.out: unknown
* [ ] graalvmPackages.truffleruby.out: unknown
* [ ] hyperhdr.out: ?
* [ ] julia_112.out: **3.5.6**
* [ ] julia-bin.out: **3.5.6**
* [ ] julia.out: **3.5.6**
* [ ] koreader.out: LibreSSL 4.3.2 ***vendored***
* [x] libressl_4_2.out: unknown
* [x] libressl.out: unknown
* [x] netcat.out: unknown (secretly is libressl)
* [x] openssl_3_5.out: 3.5.8
* [x] ~~openssl_3.out~~
* [x] openssl_4_0.out: 4.0.3
* [x] openssl_legacy.out: 3.5.8
* [x] openssl_oqs.out: 3.5.8
* [ ] pgsql-tools.out: **3.0.2**
* [ ] php82Extensions.openssl.out: unknown
* [ ] php83Extensions.openssl.out: unknown
* [ ] php84Extensions.openssl.out: unknown
* [ ] php85Extensions.openssl.out: unknown
* [x] pyfa.out: 3.5.8
* [ ] robo3t.out: unknown
* [x] rPackages.openssl.out: 3.5.8
* [x] ruby_3_3.out: 3.5.8
* [x] ruby_4_0.out: 3.5.8
* [x] ruby.out: 3.5.8
* [x] rubyPackages_3_3.openssl.out: 3.5.8
* [x] rubyPackages_4_0.openssl.out: 3.5.8
* [x] rubyPackages.openssl.out: 3.5.8
* [x] rustls-libssl.out: 3.5.8
* [ ] scilab-bin.out: unknown
* [ ] semgrep-core.out: unknown
* [ ] tor-browser.out: 3.5.9 (interestingly, this is newer than the openssl we have in nixpkgs because tor does not go through staging)
* [x] wasabibackend.out: **3.0.15**: #574796
* [x] wasabiwallet.out: **3.0.15**: #574796

## TODO:

* [ ] Create tool for extracting the version from the library.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570550
