From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openvpn3-25
Date: Sun, 22 Mar 2026 00:20:39 +0000
Message-ID: <502073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502073
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nixos-rebuild --upgrade

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building '/nix/store/894hvc1p1p75kzqpc5zcpx25mny6v728-openvpn3-25.drv'...
error: Cannot build '/nix/store/894hvc1p1p75kzqpc5zcpx25mny6v728-openvpn3-25.drv'.
Reason: builder failed with exit code 1.
Output paths:
/nix/store/88lvpgndy3vp9mj2iv8xp81zy66xy9jp-openvpn3-25
Last 25 log lines:
> [82/158] Compiling C++ object src/client/openvpn3-service-backendstart.p/openvpn3-service-backendstart.cpp.o
> [83/158] Compiling C++ object src/log/openvpn3-service-log.p/openvpn3-service-log.cpp.o
> [84/158] Compiling C++ object src/log/openvpn3-service-log.p/log-service.cpp.o
> [85/158] Compiling C++ object src/log/openvpn3-service-log.p/log-proxylog.cpp.o
> [86/158] Compiling C++ object src/netcfg/openvpn3-service-netcfg.p/meson-generated_.._.._dco_dco-keyconfig.pb.cc.o
> [87/158] Compiling C++ object src/netcfg/openvpn3-service-netcfg.p/openvpn3-service-netcfg.cpp.o
> [88/158] Compiling C++ object src/netcfg/openvpn3-service-netcfg.p/core-tunbuilder.cpp.o
> [89/158] Compiling C++ object src/netcfg/openvpn3-service-netcfg.p/netcfg-dco.cpp.o
> FAILED: [code=1] src/netcfg/openvpn3-service-netcfg.p/netcfg-dco.cpp.o
> g++ -Isrc/netcfg/openvpn3-service-netcfg.p -Isrc/netcfg -I../src/netcfg -I../openvpn3-core -I/nix/store/77s8py4qrkn8pi0km2ahnqwbxrdkkk43-asio-1.32.0/include -Isrc -I../src -I. -I.. -Isrc/dco -I/nix/store/1a97j0px7iqihzf189dsvnabzfx9cgdw-jsoncpp-1.9.6-dev/include -I/nix/store/7y50v718cz8kcq13n15w1zav3nf1ch1j-lz4-1.10.0-dev/include -I/nix/store/v38m4px5x7b39fsbcnxbi1l7n5k8a23k-systemd-259.3-dev/include -I/nix/store/5kkwjsacsl4ggcyyr190dd32g02yxwvp-tinyxml2-11.0.0/include -I/nix/store/kxih37lgv1x4yjfpxvpzjdnsgvp1w81p-gdbuspp-3/include -I/nix/store/4lsi1w9paqi22y1vn29ix5l5gvjikzqy-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/d864rlg855kf2hnnnfdzcx54grp8n10x-glib-2.86.3/lib/glib-2.0/include -I/nix/store/4lsi1w9paqi22y1vn29ix5l5gvjikzqy-glib-2.86.3-dev/include -I/nix/store/4lsi1w9paqi22y1vn29ix5l5gvjikzqy-glib-2.86.3-dev/include/gio-unix-2.0 -I/nix/store/82dp8y20h48q75ifc1dyay1qcbsqyl0p-libcap-ng-0.9-dev/include -I/nix/store/mhls76v34vlzpgh4ppmrmz55nm3rbi5s-libnl-3.12.0-dev/include/libnl3 -I/nix/store/79xszwqidf98ag703b5c82q3pwg9lyzq-openssl-3.6.1-dev/include -I/nix/store/j5h0459iy0kg4vw8appr1yi38gnpxc41-util-linux-minimal-2.41.3-dev/include/uuid -I/nix/store/m6q48f6svqnfbvyqkis60a6vw5ww0v57-protobuf-34.0/include -I/nix/store/fa5fkwk75qgsnz7ych206prvp5z1yhz8-abseil-cpp-20260107.1-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Werror -std=c++17 -Wno-non-virtual-dtor -DOVPN_TINYXML2_HAS_ERROR_NAME -DOVPN_TINYXML2_HAS_ERROR_STR -DPROTOBUF_USE_DLLS -DNOMINMAX -pthread -MD -MQ src/netcfg/openvpn3-service-netcfg.p/netcfg-dco.cpp.o -MF src/netcfg/openvpn3-service-netcfg.p/netcfg-dco.cpp.o.d -o src/netcfg/openvpn3-service-netcfg.p/netcfg-dco.cpp.o -c ../src/netcfg/netcfg-dco.cpp
> ../src/netcfg/netcfg-dco.cpp: In member function 'void NetCfgDCO::method_new_key(GVariant*)':
> ../src/netcfg/netcfg-dco.cpp:260:27: error: ignoring return value of 'bool google::protobuf::MessageLite::ParseFromString(std::string_view)', declared with attribute 'nodiscard' [-Werror=unused-result]
>   260 |     dco_kc.ParseFromString(base64->decode(key_config));
>       |     ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
> In file included from /nix/store/m6q48f6svqnfbvyqkis60a6vw5ww0v57-protobuf-34.0/include/google/protobuf/generated_message_tctable_decl.h:24,
>                  from src/dco/dco-keyconfig.pb.h:24,
>                  from ../src/netcfg/netcfg-dco.cpp:26:
> /nix/store/m6q48f6svqnfbvyqkis60a6vw5ww0v57-protobuf-34.0/include/google/protobuf/message_lite.h:684:3: note: declared here
>   684 |   ParseFromString(absl::string_view data);
>       |   ^~~~~~~~~~~~~~~
> cc1plus: all warnings being treated as errors
> [90/158] Compiling C++ object src/netcfg/openvpn3-service-netcfg.p/netcfg-device.cpp.o
> [91/158] Compiling C++ object src/netcfg/openvpn3-service-netcfg.p/netcfg-service.cpp.o
> [92/158] Compiling C++ object src/client/openvpn3-service-client.p/openvpn3-service-client.cpp.o
> ninja: build stopped: subcommand failed.
For full logs, run:
nix log /nix/store/894hvc1p1p75kzqpc5zcpx25mny6v728-openvpn3-25.drv
```

### Additional context

but other error in Hydra. https://hydra.nixos.org/search?query=openvpn3

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260320.c45258c`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.1`
- channels(root): `"nixos"`
- nixpkgs: `/nix/store/3qsfan1vf5f0mkh15xlvn6img3ah5jdz-source`


### Notify maintainers

@JarvisCraft 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502073
