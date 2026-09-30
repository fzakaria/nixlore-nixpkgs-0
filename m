From: "Shochraos" <Shochraos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: feather
Date: Wed, 30 Sep 2026 17:22:37 +0000
Message-ID: <568739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568739
X-GitHub-Login: Shochraos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Add feather to nix config
2. Build the system

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347318723

### Relevant log output
```console
┃        > make[2]: *** Waiting for unfinished jobs....
┃        > [ 35%] Building CXX object monero/src/cryptonote_core/CMakeFiles/obj_cryptonote_core.dir/cryptonote_tx_utils.cpp.o
┃        > warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
┃        > [ 35%] Building CXX object monero/src/cryptonote_core/CMakeFiles/obj_cryptonote_core.dir/tx_verification_utils.cpp.o
┃        > warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
┃        > [ 35%] Built target obj_blockchain_db
┃        > [ 35%] Built target obj_cryptonote_basic
┃        > [ 35%] Built target obj_epee
┃        > [ 35%] Built target obj_cryptonote_core
┃        > /build/source/monero/src/wallet/node_rpc_proxy.cpp: In member function 'boost::optional<std::__cxx11::basic_string<char> > tools::NodeRPCProxy::get_fee_quantization_mask(uint64_t&)':
┃        > /build/source/monero/src/wallet/node_rpc_proxy.cpp:283:3: warning: 'height' may be used uninitialized [-Wmaybe-uninitialized]
┃        >   283 |   if (m_dynamic_base_fee_estimate_cached_height != height)
┃        >       |   ^~
┃        > /build/source/monero/src/wallet/node_rpc_proxy.cpp:275:12: note: 'height' was declared here
┃        >   275 |   uint64_t height;
┃        >       |            ^~~~~~
┃        > /build/source/monero/src/wallet/node_rpc_proxy.cpp: In member function 'boost::optional<std::__cxx11::basic_string<char> > tools::NodeRPCProxy::get_dynamic_base_fee_estimate_2021_scaling(uint64_t, std::vector<long unsigned int>&)':
┃        > /build/source/monero/src/wallet/node_rpc_proxy.cpp:237:3: warning: 'height' may be used uninitialized [-Wmaybe-uninitialized]
┃        >   237 |   if (m_dynamic_base_fee_estimate_cached_height != height || m_dynamic_base_fee_estimate_grace_blocks != grace_blocks)
┃        >       |   ^~
┃        > /build/source/monero/src/wallet/node_rpc_proxy.cpp:229:12: note: 'height' was declared here
┃        >   229 |   uint64_t height;
┃        >       |            ^~~~~~
┃        > make[1]: *** [CMakeFiles/Makefile2:2533: monero/src/wallet/CMakeFiles/obj_wallet.dir/all] Error 2
┃        > make: *** [Makefile:136: all] Error 2
┃        For full logs, run:
┃          nix log /nix/store/w9m3aqx61410lvkfr8j6m05aam10aqrg-feather-2.9.1.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.7, NixOS, 26.11 (Zokor), 26.11.20260922.6774f7b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/qwxy08ayap8i424l0iygmcj671h7qpgm-b54nhac0czv6fq1wr72gna7vkjxfnbk9-source`

### Notify maintainers

@surfaceflinger

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568739
