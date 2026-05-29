From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] onnxruntime: never treat warnings as fatal
Date: Fri, 29 May 2026 14:41:04 +0000
Message-ID: <525603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525603
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

onnxruntime is currently failing on staging with:
```
/build/source/onnxruntime/test/ir/graph_test.cc:253:26: error: 'void google::protobuf::RepeatedField< <template-parameter-1-1> >::Resize(int, const Element&) [with Element = long int]' is deprecated [-Werror=deprecated-declarations]
  253 |   m_indicies_data->Resize(static_cast<int>(indices.size()), 0);
      |   ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-- snip --
/build/source/onnxruntime/test/ir/graph_test.cc:257:16: error: 'void google::protobuf::RepeatedField< <template-parameter-1-1> >::Resize(int, const Element&) [with Element = long int]' is deprecated [-Werror=deprecated-declarations]
      |   ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
This is one of several cases of onnxruntime having broken on library updates. This also occured in
https://github.com/NixOS/nixpkgs/commit/d54a79262512ba6e0b163e9a4a3fdd4bfdc7d744, where we introduced a messy workaround by patching the library. We believe this was a mistake (sorry! that was written before I was more familiar with Nixpkgs/packaging and the relevant incentives and motivations and I apologize for making a bit of a mess).

In general, -Werror is highly susceptible to changes in libraries, compilers, and other components. In Nixpkgs, we often move faster than upstream, and that is extremely wont to cause breakage. Packages often use warnings like deprecations to inform packages of changes in a non-breaking way, but we are not able to meaningfully respond in Nixpkgs. We can either just ignore the warnings, or patch away the issues. The latter seems like a great deal of work for a constantly-moving target (like the commit linked above), and provides questionable utility.

Thus, we simply promote `--compile-no-warning-as-error` from being CUDA-only to applying in all cases. This fixes the build failure on staging as a side-effect of cleaning up this issue.

Alternatively, we could just use `-Wno-error=deprecated-declarations` or patch for the staging fix, but we believe this is a more correct solution.

For the record, this was attempted in https://github.com/NixOS/nixpkgs/pull/523244#discussion_r3295227579, but apparently it didn't work there. I'm not quite sure why, maybe just a different flag?

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525603
base-commit: c6627aead70f759300adb030b33b614b688259a9
