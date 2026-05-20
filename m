From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlivePackages.texlive-scripts: mktexpk missing dependency on metafont
Date: Wed, 20 May 2026 10:55:47 +0000
Message-ID: <522204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522204
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

In my texstudio installation I found following command had failed and prevented my document from compiling
```bash
mktexpk --mfmode / --bdpi 600 --mag 1+0/600 --dpi 600 ecbx1000
```
The issue seems to be that `mktexpk` script tries to call metafont, which is missing. It is contained in the package `pkgs.texlivePackages.metafont`.

### Steps to reproduce
```nix
# shell.nix

let
	pkgs = import <nixpkgs> { config = {}; overlays = []; }; 
in pkgs.mkShellNoCC {
	packages = [ pkgs.gnused pkgs.texliveBasic pkgs.texlivePackages.texlive-scripts ];
	shellHook = ''
		set -x
		mktexpk --mfmode / --bdpi 600 --mag 1+0/600 --dpi 600 ecbx1000
		sed -n "110,115p" ${pkgs.texlivePackages.texlive-scripts}/bin/mktexpk
		set +x
		exit
	'';
}
```
### Expected behaviour

Not sure exactly. Manually adding metafont to my environment fixed the compilation issue.

### Screenshots

_No response_

### Relevant log output
```console
$ nix-shell
+++ mktexpk --mfmode / --bdpi 600 --mag 1+0/600 --dpi 600 ecbx1000
/nix/store/a2bj3hwywkjl6mq3g699f4p5qg3nj7hf-texlive-scripts-75669/bin/mktexpk: line 124: mf: command not found
mktexpk: Mismatched mode ljfour and resolution 600; ignoring mode.
mktexpk: Running mf \mode:=ljfour; mag:=1+0/600; nonstopmode; input ecbx1000
/nix/store/a2bj3hwywkjl6mq3g699f4p5qg3nj7hf-texlive-scripts-75669/bin/mktexpk: line 241: mf: command not found
grep: ecbx1000.log: No such file or directory
mktexpk: `mf \mode:=ljfour; mag:=1+0/600; nonstopmode; input ecbx1000' failed to make ecbx1000.600pk.
+++ sed -n 110,115p /nix/store/v589jxf3yjlxgbxddjx9cq720lwiyrk3-texlive-scripts-75669/bin/mktexpk
  # determine the progname of metafont to use; prefer mf-nowin.
  if (mf-nowin --version) >/dev/null 2>&1; then
    MF="mf-nowin -progname=mf"
  else
    MF=mf
  fi
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.9, NixOS, 25.11 (Xantusia), 25.11.11112.687f05a9184c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/6b0lbi34dkg4nrxza7ycppr037w7yi6w-nixos-25.11/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522204
