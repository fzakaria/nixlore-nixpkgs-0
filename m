From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kmod: enable signature inspection
Date: Tue, 24 Nov 2026 17:01:59 +0000
Message-ID: <592642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592642
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `openssl` to the build to enable signature information in `modinfo` etc.

As NixOS uses deterministic module signing by default now (#571181), it only makes sense to add support to inspection utilities like `modinfo`.

Tested baseline with kmod 31 from unstable/master, not 34.2 in staging #525525. Test with binary from `nixpkgs-review` confirms the new output.

Before:
```
$ modinfo sd_mod
...
sig_id:         PKCS#7
signer:         
sig_key:        
sig_hashalgo:   unknown
signature:      
```
After:
```
$ modinfo sd_mod
...
sig_id:         PKCS#7
signer:         ko
sig_key:        7F:7E:C0:E0:6C:53:B5:07:A5:D3:E4:E0:44:45:D8:96:C1
sig_hashalgo:   sha256
signature:      30:45:02:20:1A:DD:31:22:12:D9:2C:68:C1:2E:C3:B2:E1:9B:29:94:
		63:38:AA:78:C7:AA:5E:66:D9:A3:A6:CD:91:F2:76:B2:02:21:00:C9:
		B9:69:B1:3D:9A:AA:C1:9A:0E:F1:D9:1B:41:00:2E:EF:1D:5D:B5:86:
		14:FC:25:00:87:C8:93:F8:12:AC:06
```
## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/592642
base-commit: 79c438cf0f47dc8cfe4349b53c3b5f14bc83e1c7
