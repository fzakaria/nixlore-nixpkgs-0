From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pdns-recursor: remove references from --version outputs to reduce closure size
Date: Mon, 02 Nov 2026 07:29:35 +0000
Message-ID: <582120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582120
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `--version` output for `pdns_recursor` packages contain configure time parameters, including nix store paths to dev packages, that aren't actually used by the program itself.

Remove these references by replacing nix store paths in configure flags with invalid ones. This approach/command is copied from `net-snmp` package.

Old size:
```bash
# nix path-info -S ./result        
/nix/store/xn9qlzv8cffsab7lnhkzgzfdbrfwnn4q-pdns-recursor-5.4.6   601216800
```
New size:
```bash
# nix path-info -S ./result                                                                  
/nix/store/l0rmc9wbxll6n59vgsk2vmsillyd7whz-pdns-recursor-5.4.6   269746304
```
Old output:
```
PowerDNS Recursor 5.4.6 (C) PowerDNS.COM BV
Using 64-bits mode. Built using gcc 16.2.0.
PowerDNS comes with ABSOLUTELY NO WARRANTY. This is free software, and you are welcome to redistribute it according to the terms of the GPL version 2.
Features: libcrypto-ecdsa libcrypto-ed25519 libcrypto-ed448 libcrypto-eddsa lua nod protobuf sodium libssl curl DoT scrypt
Configured with: " '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/xn9qlzv8cffsab7lnhkzgzfdbrfwnn4q-pdns-recursor-5.4.6' '--enable-reproducible' '--enable-systemd' '--enable-dns-over-tls' '--with-boost=/nix/store/46anxcbxwp1jj2d3lpjbdvkvs2vw7zmf-boost-1.91.0-dev' 'sysconfdir=/etc/pdns-recursor' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG=pkg-config' 'PKG_CONFIG_PATH=/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/pkgconfig:/nix/store/46anxcbxwp1jj2d3lpjbdvkvs2vw7zmf-boost-1.91.0-dev/lib/pkgconfig:/nix/store/wps4g7kaj73d2zs53a5cfimw1bnb3c99-openssl-3.5.9-dev/lib/pkgconfig:/nix/store/gybvjdl14lbgym7958hkigsr3xwb4c7l-systemd-262-dev/lib/pkgconfig:/nix/store/gybvjdl14lbgym7958hkigsr3xwb4c7l-systemd-262-dev/share/pkgconfig:/nix/store/k5n0h079afl26rppwz1ca98d2rwdjcwf-luajit-2.1.1785763465/lib/pkgconfig:/nix/store/dld849p8yk2vl2nk5a89hc8dvc6bgssa-libsodium-1.0.22-unstable-2026-09-28-dev/lib/pkgconfig:/nix/store/zxvysjs44vl0hh0iqmh1s9jfjv9725x9-curl-8.22.0-dev/lib/pkgconfig:/nix/store/vqqz42af3hm89plcfg6sxmic32v2praa-brotli-1.2.0-dev/lib/pkgconfig:/nix/store/36jqif7m8jgnk14zaxzs6fl9lknjch8w-krb5-1.22.2-dev/lib/pkgconfig:/nix/store/f5f0aiz1kvr59vxaw90sh1l37sawbbw0-nghttp2-1.70.0-dev/lib/pkgconfig:/nix/store/ii34lqar1njxh1iwdh8x1jn64a6dwb6k-nghttp3-1.18.0-dev/lib/pkgconfig:/nix/store/3a2f8ap1mw785l27mrwxjnbkx8p96r09-ngtcp2-1.23.0-dev/lib/pkgconfig:/nix/store/i1kkgraqhy9g3ji3mp8xp3hf9mwzxmbr-libidn2-2.3.8-dev/lib/pkgconfig:/nix/store/k06ix9y47imj2qwk22633l76k1ijkpk5-libpsl-0.21.5-dev/lib/pkgconfig:/nix/store/f995x45394l89346wpwkpc08fxj8glvg-libssh2-1.11.1-dev/lib/pkgconfig:/nix/store/a76rmqrp6l3w6h9pppfwzb3s6dzi0y4g-zlib-1.3.2-dev/share/pkgconfig:/nix/store/l9f17m3j280r2gmb7gksl4r1dycxylin-zstd-1.5.7-dev/lib/pkgconfig'"
```
New output:
```
PowerDNS Recursor 5.4.6 (C) PowerDNS.COM BV
Using 64-bits mode. Built using gcc 16.2.0.
PowerDNS comes with ABSOLUTELY NO WARRANTY. This is free software, and you are welcome to redistribute it according to the terms of the GPL version 2.
Features: libcrypto-ecdsa libcrypto-ed25519 libcrypto-ed448 libcrypto-eddsa lua nod protobuf sodium libssl curl DoT scrypt
Configured with: " '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-pdns-recursor-5.4.6' '--enable-reproducible' '--enable-systemd' '--enable-dns-over-tls' '--with-boost=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-boost-1.91.0-dev' 'sysconfdir=/etc/pdns-recursor' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG=pkg-config' 'PKG_CONFIG_PATH=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-python3-3.14.8/lib/pkgconfig:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-boost-1.91.0-dev/lib/pkgconfig:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.9-dev/lib/pkgconfig:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-systemd-262-dev/lib/pkgconfig:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-systemd-262-dev/share/pkgconfig:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-luajit-2.1.1785763465/lib/pkgconfig:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsodium-1.0.22-unstable-2026-09-28-dev/lib/pkgconfig:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-curl-8.22.0-dev/lib/pkgconfig:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-brotli-1.2.0-dev/lib/pkgconfig:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-krb5-1.22.2-dev/lib/pkgconfig:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-nghttp2-1.70.0-dev/lib/pkgconfig:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-nghttp3-1.18.0-dev/lib/pkgconfig:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ngtcp2-1.23.0-dev/lib/pkgconfig:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libidn2-2.3.8-dev/lib/pkgconfig:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libpsl-0.21.5-dev/lib/pkgconfig:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libssh2-1.11.1-dev/lib/pkgconfig:/nix/store/ee
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582120
base-commit: 660a2683f8c3d9f4c045ce0578bd714348d4e5b6
