From: "AdrielVelazquez" <AdrielVelazquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] antigravity-cli: Update to 1.0.3 and adding additonal maintainer
Date: Wed, 27 May 2026 15:39:31 +0000
Message-ID: <524900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524900
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three components in this PR: 

1. The original python script use the auto-updater url instead of just going directly to the tar that we already provided to download the binary.  The auto-updater url will change the binary version within the same commit hash **(which we don't want)**. This changes the updater script to a simple bash script since we're only really doing curl and tar. 

2. Google has updated to a new binary version. (https://storage.googleapis.com/antigravity-public/)

```
curl -sSL https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.3-6459114696605696/linux-arm/manifest.json
  {
      "version": "1.0.3",
      "url": "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.3-6459114696605696/linux-arm/cli_linux_arm64.tar.gz",
      "sha512": "9ddbe4784794adca7e46a5c91a458a9b418daa733bbd788442f73b6d454b1d9dcb4f29685a02bf13afab7dce0e8736804ecc3dcb577721f6811a4a83bb904ee4"
    }
curl -sSL https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.3-6459114696605696/linux-x64/manifest.json
{
      "version": "1.0.3",
      "url": "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.3-6459114696605696/linux-x64/cli_linux_x64.tar.gz",
      "sha512": "5a645884d47aba67a56d0e8f4909fb9c082595d93890f3c59d88b672817663c53179d24a59bc31ea6225f97ce9c0d440cb2cec4c592cb7d66293c1d1253463e9"
}

curl -sSL https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.3-6459114696605696/darwin-x64/manifest.json
{
      "version": "1.0.3",
      "url": "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.3-6459114696605696/darwin-x64/cli_mac_x64.tar.gz",
      "sha512": "053c7a5e0c9e3c41487acb5337be93ddf58be033ca8308d3eed79bbafe2327210f474198578fd8054808400f0cfcf43e596e9730dc28953d4226d861ab10c596"
 }

curl -sSL https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.3-6459114696605696/darwin-arm/manifest.json
 {
      "version": "1.0.3",
      "url": "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.3-6459114696605696/darwin-arm/cli_mac_arm64.tar.gz",
      "sha512": "40ebd30a845ecdf068e3813a93321ee68fcb818b9cde99cb21fbb4dd9942870a8b71cb19e2bcc52738e959d91674b174d05329907b3bf474217e09cf0d54dfab"
    }
```




Here is the successful build. 
```
.nixos main*​​ ☸ security-1 
❯ agy --version
1.0.3
  ```
  
  3. Added myself as a maintainer of this as well. 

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
- [x ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/524900
base-commit: 2f02d41d310dce1d38f7f374decbc0293545356c
