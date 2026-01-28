From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxscript: disable flaky cuda tests
Date: Wed, 28 Jan 2026 18:52:04 +0000
Message-ID: <484764.c3813224820@nixpkgs.nixlore.dev>
In-Reply-To: <484764@nixpkgs.nixlore.dev>
References: <484764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484764#issuecomment-3813224820
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seriously speaking:

- nondeterminism is not really a reason for disabling tests, esp. for parallel programs where it's inherent;
- rather than a boolean (fail/success) we really want the percentage out;
- we indeed could implement this stats logic in setup hooks and even write metrics to nix-support/, but admittedly this is kind of a bad layer to do this (Hydra's place being the more obvious candidate)

On 28 January 2026 15:46:16 UTC, "Gaétan Lepage" ***@***.***> wrote:
>&lt;!--
>^ Please summarise the changes you have done and explain why they are necessary here ^
>
>For package updates please link to a changelog or describe changes, this helps your fellow maintainers discover breaking updates.
>For new packages please briefly describe the package or provide a link to its homepage.
>--&gt;
>
>## Things done
>
>```
>FAILED onnxscript/rewriter/rules/common/_fuse_pad_into_conv_test.py::FuseConvPadTest::test_fuse_pad_into_conv_4 - AssertionError:
>Not equal to tolerance rtol=0, atol=0
>
>Mismatched elements: 2043 / 2520 (81.1%)
>Max absolute difference among violations: 3.8146973e-06
>Max relative difference among violations: 0.00052819
> ACTUAL: array([[[[[ 1.049978,  2.382957,  3.18309 , ...,  0.109219, -0.705735,
>           -1.020914],
>          [ 0.727048,  4.678765,  4.825941, ...,  4.942149,  5.020426,...
> DESIRED: array([[[[[ 1.049977,  2.382957,  3.18309 , ...,  0.109219, -0.705735,
>           -1.020914],
>          [ 0.727048,  4.678766,  4.825942, ...,  4.942148,  5.020427,...
>FAILED onnxscript/rewriter/rules/common/_fuse_pad_into_conv_test.py::FuseConvPadTest::test_fuse_pad_into_conv_5 - AssertionError:
>Not equal to tolerance rtol=0, atol=0
>
>Mismatched elements: 2043 / 2520 (81.1%)
>Max absolute difference among violations: 3.8146973e-06
>Max relative difference among violations: 0.00052819
> ACTUAL: array([[[[[ 1.049978,  2.382957,  3.18309 , ...,  0.109219, -0.705735,
>           -1.020914],
>          [ 0.727048,  4.678765,  4.825941, ...,  4.942149,  5.020426,...
> DESIRED: array([[[[[ 1.049977,  2.382957,  3.18309 , ...,  0.109219, -0.705735,
>           -1.020914],
>          [ 0.727048,  4.678766,  4.825942, ...,  4.942148,  5.020427,...
>FAILED onnxscript/rewriter/rules/common/_fuse_pad_into_conv_test.py::FuseConvPadTest::test_fuse_pad_into_conv_6 - AssertionError:
>Not equal to tolerance rtol=0, atol=0
>
>Mismatched elements: 2560 / 2880 (88.9%)
>Max absolute difference among violations: 0.00281596
>Max relative difference among violations: 0.6178971
> ACTUAL: array([[[[[ 0.000000e+00,  0.000000e+00,  0.000000e+00, ...,
>            0.000000e+00,  0.000000e+00,  0.000000e+00],
>          [ 4.267471e+00,  2.317511e+00,  2.724599e+00, ...,...
> DESIRED: array([[[[[ 0.000000e+00,  0.000000e+00,  0.000000e+00, ...,
>            0.000000e+00,  0.000000e+00,  0.000000e+00],
>          [ 4.267610e+00,  2.317051e+00,  2.724379e+00, ...,...
>FAILED onnxscript/rewriter/rules/common/_fuse_pad_into_conv_test.py::FuseConvPadTest::test_fuse_pad_into_conv_7 - AssertionError:
>Not equal to tolerance rtol=0, atol=0
>
>Mismatched elements: 2560 / 2880 (88.9%)
>Max absolute difference among violations: 0.00281596
>Max relative difference among violations: 0.6178971
> ACTUAL: array([[[[[ 0.000000e+00,  0.000000e+00,  0.000000e+00, ...,
>            0.000000e+00,  0.000000e+00,  0.000000e+00],
>          [ 4.267471e+00,  2.317511e+00,  2.724599e+00, ...,...
> DESIRED: array([[[[[ 0.000000e+00,  0.000000e+00,  0.000000e+00, ...,
>            0.000000e+00,  0.000000e+00,  0.000000e+00],
>          [ 4.267610e+00,  2.317051e+00,  2.724379e+00, ...,...
>= 4 failed, 4027 passed, 1862 skipped, 34 deselected, 213 xfailed, 21389 warnings in 555.90s (0:09:15) =
>```
>
>https://hydra.nixos-cuda.org/build/137915
>
>cc @SomeoneSerge
>
>- Built on platform:
>  - [ ] x86_64-linux
>  - [ ] aarch64-linux
>  - [ ] x86_64-darwin
>  - [ ] aarch64-darwin
>- Tested, as applicable:
>  - [ ] [NixOS tests] in [nixos/tests].
>  - [ ] [Package tests] at `passthru.tests`.
>  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and &quot;core&quot; functionality.
>- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
>- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
>- Nixpkgs Release Notes
>  - [ ] Package update: when the change is major or breaking.
>- NixOS Release Notes
>  - [ ] Module addition: when adding a new NixOS module.
>  - [ ] Module update: when the change is significant.
>- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
>
>[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
>[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
>[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
>
>[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
>[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
>[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
>[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
>[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
>[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
>
>You can view, comment on, or merge this pull request online at:
>
>  https://github.com/NixOS/nixpkgs/pull/484764
>
>-- Commit Summary --
>
>  * python3Packages.onnxscript: disable flaky cuda tests
>
>-- File Changes --
>
>    M pkgs/development/python-modules/onnxscript/default.nix (6)
>
>-- Patch Links --
>
>https://github.com/NixOS/nixpkgs/pull/484764.patch
>https://github.com/NixOS/nixpkgs/pull/484764.diff
>
