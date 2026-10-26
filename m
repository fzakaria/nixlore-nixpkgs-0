From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl_3_5: disable afalg engine
Date: Mon, 26 Oct 2026 01:37:49 +0000
Message-ID: <579040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579040
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this test is dependent on properties of the build kernel. it seems that additional restrictions to af_alg in kernel 7.3 are causing this test to fail. upstream dropped this test with the removal of engine support in openssl v4, so let's just disable this test for now to work around the issue.

failure logs:
```
30-test_afalg.t ......................... 
# The results of this test will end up in test-runs/test_afalg
1..1
    # Subtest: ../../test/afalgtest
    1..2
        # Subtest: test_afalg_aes_cbc
        1..3
ALG_PERR: engines/e_afalg.c(462): Failed to bind socket : No such file or directory
        # ERROR: (bool) 'EVP_CipherInit_ex(ctx, cipher, e, key, iv, 1) == true' failed @ test/afalgtest.c:79
        # false
        # 80B3FAF7FF7F0000:error:40000067:lib(128)::socket bind failed:engines/e_afalg.c:463:
        # OPENSSL_TEST_RAND_SEED=1792953249
        not ok 1 - iteration 1
ALG_PERR: engines/e_afalg.c(462): Failed to bind socket : No such file or directory
        # ERROR: (bool) 'EVP_CipherInit_ex(ctx, cipher, e, key, iv, 1) == true' failed @ test/afalgtest.c:79
        # false
        # 80B3FAF7FF7F0000:error:40000067:lib(128)::socket bind failed:engines/e_afalg.c:463:
        # OPENSSL_TEST_RAND_SEED=1792953249
        not ok 2 - iteration 2
ALG_PERR: engines/e_afalg.c(462): Failed to bind socket : No such file or directory
        # ERROR: (bool) 'EVP_CipherInit_ex(ctx, cipher, e, key, iv, 1) == true' failed @ test/afalgtest.c:79
        # false
        # 80B3FAF7FF7F0000:error:40000067:lib(128)::socket bind failed:engines/e_afalg.c:463:
        # OPENSSL_TEST_RAND_SEED=1792953249
        not ok 3 - iteration 3
    # OPENSSL_TEST_RAND_SEED=1792953249
    not ok 1 - test_afalg_aes_cbc
    ok 2 - test_pr16743
../../util/wrap.pl ../../test/afalgtest => 1
not ok 1 - running afalgtest

#   Failed test 'running afalgtest'
#   at test/recipes/30-test_afalg.t line 21.
# Looks like you failed 1 test of 1.
Dubious, test returned 1 (wstat 256, 0x100)
Failed 1/1 subtests
```
```
Test Summary Report
-------------------
30-test_afalg.t                       (Wstat: 256 (exited 1) Tests: 1 Failed: 1)
  Failed test:  1
  Non-zero exit status: 1
Files=347, Tests=4521, 777 wallclock secs (13.50 usr  2.07 sys + 578.76 cusr 317.03 csys = 911.36 CPU)
Result: FAIL
make[2]: *** [Makefile:3958: run_tests] Error 1
make[2]: Leaving directory '/build/openssl-3.5.9'
make[1]: *** [Makefile:3955: _tests] Error 2
make[1]: Leaving directory '/build/openssl-3.5.9'
make: *** [Makefile:3953: tests] Error 2
```
full: [openssl-3.5.9.log](https://github.com/user-attachments/files/33943032/openssl-3.5.9.log)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579040
base-commit: 93f41d5bd7dfb5561ad06146f37015eef394ff58
