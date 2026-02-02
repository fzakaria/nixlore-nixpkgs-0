From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: waybar
Date: Mon, 02 Feb 2026 11:18:12 +0000
Message-ID: <486238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486238
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Try to build waybar in the current version of nixpkgs. The build fails with the error message below.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
FAILED: [code=1] waybar.p/src_bar.cpp.o
g++ -Iwaybar.p -I. -I.. -I../include -I../subprojects/cava-0.10.7-beta/include -Iresources/icons -Iprotocol -I/nix/store/py742dlf2lknyw7p25xh6jc2vkappw5f-wayland-1.24.0-dev/include -I/nix/store/06sq3m77i1z73x640qskhp2pqjlilwkd-fmt-12.1.0-dev/include -I/nix/store/kf75nim28x2638q>
../src/bar.cpp: In constructor 'waybar::Bar::Bar(waybar::waybar_output*, const Json::Value&)':
../src/bar.cpp:232:65: error: cannot convert 'Json::String' {aka 'std::__cxx11::basic_string<char>'} to 'const char*'
  232 |   gtk_layer_set_namespace(gtk_window, config["name"].isString() ? config["name"].asString() : "waybar");
      |                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                 |
      |                                                                 Json::String {aka std::__cxx11::basic_string<char>}
```
### Additional context

Unsure if I have searched hydra correctly, but I've found https://hydra.nixos.org/build/320776185. Following the cached failure (upower) it seems like it builds successfully.

### System metadata

[~/Development/nix-template] <main> * nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260120.80e4adb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/nwl155y14v16b74j1fbc61ryq2dbk5hg-source

### Notify maintainers

@berbiche @khaneliman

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
GitHub: https://github.com/NixOS/nixpkgs/issues/486238
