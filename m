From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] teleport_18: 18.10.0 -> 18.11.10
Date: Thu, 10 Dec 2026 21:41:23 +0000
Message-ID: <600511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600511
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my best effort at updating teleport_18. The problem stated in #579289 seems to be continuing. Teleport v19 is released, but source code is still not available. Also newer versions of the v18 branch are released but without source code.

The build currently fails with the following error:

       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs4_NtNtCsexRpDEHPZy8_9aws_lc_rs5pqdsa9signatureNtB5_26PqdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0x19b): undefined reference to `AWS_LC_EVP_PKEY_free'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs4_NtNtCsexRpDEHPZy8_9aws_lc_rs5pqdsa9signatureNtB5_26PqdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0x1e2): undefined reference to `AWS_LC_EVP_PKEY_free'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/gzkniqyscz9mwgvgi4z94khc6z4r766r-teleport-rdpclient-18.11.10/lib/librdp_client.a(rdp_client-b9cfe6c9c3a60381.aws_lc_rs-353b998f73a6b8a7.aws_lc_rs.a96d945e13896192-cgu.0.rcgu.o.rcgu.o): in function `<aws_lc_rs::ec::signature::EcdsaVerificationAlgorithm as aws_lc_rs::signature::VerificationAlgorithm>::verify_sig':
       > (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0x84): undefined reference to `AWS_LC_EVP_MD_CTX_init'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0xb3): undefined reference to `AWS_LC_EVP_DigestVerifyInit'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0xd2): undefined reference to `AWS_LC_EVP_DigestVerify'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0xe3): undefined reference to `AWS_LC_EVP_MD_CTX_cleanup'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0x102): undefined reference to `AWS_LC_EVP_MD_CTX_init'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0x131): undefined reference to `AWS_LC_EVP_DigestVerifyInit'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0x150): undefined reference to `AWS_LC_EVP_DigestVerify'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0x161): undefined reference to `AWS_LC_EVP_MD_CTX_cleanup'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0x16a): undefined reference to `AWS_LC_OPENSSL_free'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0x173): undefined reference to `AWS_LC_EVP_PKEY_free'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0x192): undefined reference to `AWS_LC_EVP_MD_CTX_cleanup'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0x19b): undefined reference to `AWS_LC_OPENSSL_free'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0x1a5): undefined reference to `AWS_LC_EVP_PKEY_free'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0x1ba): undefined reference to `AWS_LC_EVP_MD_CTX_cleanup'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm10verify_sig+0x1c4): undefined reference to `AWS_LC_EVP_PKEY_free'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/gzkniqyscz9mwgvgi4z94khc6z4r766r-teleport-rdpclient-18.11.10/lib/librdp_client.a(rdp_client-b9cfe6c9c3a60381.aws_lc_rs-353b998f73a6b8a7.aws_lc_rs.a96d945e13896192-cgu.0.rcgu.o.rcgu.o): in function `<aws_lc_rs::ec::signature::EcdsaVerificationAlgorithm as aws_lc_rs::signature::VerificationAlgorithm>::verify_digest_sig':
       > (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm17verify_digest_sig+0x9e): undefined reference to `AWS_LC_OPENSSL_free'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm17verify_digest_sig+0xc3): undefined reference to `AWS_LC_EVP_PKEY_free'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm17verify_digest_sig+0xe1): undefined reference to `AWS_LC_OPENSSL_free'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm17verify_digest_sig+0xeb): undefined reference to `AWS_LC_EVP_PKEY_free'
       > /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text._RNvXs9_NtNtCsexRpDEHPZy8_9aws_lc_rs2ec9signatureNtB5_26EcdsaVerificationAlgorithmNtNtB9_9signature21VerificationAlgorithm17verify_digest_sig+0x100): undefined reference to `AWS_LC_EVP_PKEY_free'
       > collect2: error: ld returned 1 exit status

Closes #599444

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600511
base-commit: be79497455938e2c4050ad19ae683eccc65909c6
