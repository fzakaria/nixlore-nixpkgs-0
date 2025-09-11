From: "padhia" <padhia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: seafile-client
Date: Thu, 11 Sep 2025 15:24:19 +0000
Message-ID: <442063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442063
X-GitHub-Login: padhia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`seafile-client` fails to build because `libsForQt5.qt5.qtwebengine` has been declared as unmaintained with open outstanding CVEs. 

It seems arch AUR has been able to successfully [build](https://aur.archlinux.org/packages/seafile-client) `seafile-client` by using `qt6` and `qt5compat`. Is it possible to take a similar approach and create a Nix package for `seafile-client` using `qt6` libraries and `qt5compat`?

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error:
       … while calling the 'head' builtin
         at /nix/store/9rfm3gjhphdvi7qnzdsi7piw1gi4c8vp-source/lib/attrsets.nix:1701:13:
         1700|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1701|             head values
             |             ^
         1702|           else

       … while evaluating the attribute 'value'
         at /nix/store/9rfm3gjhphdvi7qnzdsi7piw1gi4c8vp-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/9rfm3gjhphdvi7qnzdsi7piw1gi4c8vp-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/9rfm3gjhphdvi7qnzdsi7piw1gi4c8vp-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.home-manager-padhia.serviceConfig':

       … while evaluating definitions from `/nix/store/hq58chz9b3aavyw00axsyaagv3jlbspr-source/nixos':

       … while evaluating the option `home-manager.users.padhia.home.file.".config/autostart/com.seafile.seafile-applet.desktop".source':

       … while evaluating definitions from `/nix/store/n2xyjpgldmb50d7kgmsvkks4y44z7l0s-source/home/modules/non-work.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘qtwebengine-5.15.19’ in /nix/store/9rfm3gjhphdvi7qnzdsi7piw1gi4c8vp-source/pkgs/development/libraries/qt-5/modules/qtwebengine.nix:442 is marked as insecure, refusing to evaluate.
```

### Additional context

arch AUR `seafile-client` package: https://aur.archlinux.org/packages/seafile-client

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5, NixOS, 25.11 (Xantusia), 25.11.20250905.8eb28ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/6wpzhvnb026lab4b2pzph2qlql4zwasa-source`
```

### Notify maintainers

@pbsds @schmittlauch 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442063
