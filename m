From: "Kyamel" <Kyamel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Webots r2025a
Date: Fri, 09 Oct 2026 14:54:53 +0000
Message-ID: <572155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572155
X-GitHub-Login: Kyamel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [Webots](https://cyberbotics.com/), an open-source robot simulator, at version R2025a.

This package uses the official prebuilt Linux release and patches its dependencies for NixOS. Python, Java, and MATLAB runtimes are left to the user, allowing custom environments for robot controllers.

### Known issue: HTTP/2 asset downloads

During testing, Webots intermittently failed to download remote assets from `raw.githubusercontent.com`, reporting errors such as:

```text
Server is unable to maintain the header compression context for the connection
Connection closed
```

This can result in missing textures or other assets in simulation worlds. The root cause has not yet been identified. The issue may be related to Qt's HTTP/2 handling.

**Workaround:** Manually download the assets archive from the [Webots R2025a release](https://github.com/cyberbotics/webots/releases/tag/R2025a) and extract it into the Webots cache directory, preserving the `assets` subdirectory:

```text
~/.cache/Cyberbotics/Webots/assets/
```

### Testing

- GUI startup and simulation of sample worlds
- C controller execution
- Python controller execution using an external Python environment
- Java controller execution using an external JDK 17, including JNI integration
- MATLAB API files are included, but runtime execution was not tested

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [[NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests)] in [[nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)].
  - [ ] [[Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)] at `passthru.tests`.
  - [ ] Tests in [[lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests)] or [[pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [[nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [[CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)], [pkgs/README.md], [[maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md)] and other READMEs.
- [ ] Follows the [[automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

###

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572155
base-commit: 11046ef2c574e8a5cd5255882d2344009390f7ce
