From: "benoitdr" <benoitdr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ms-toolsai.jupyter: matplotlib widget not working
Date: Tue, 10 Mar 2026 20:04:29 +0000
Message-ID: <498630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498630
X-GitHub-Login: benoitdr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When using '%matplotlib widget´, the graph is not displayed and the kernel hangs.



### Steps to reproduce

flake.nix :
```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
    pythonWithPackages = pkgs.python313.withPackages (pythonPackages: with pythonPackages; [
      jupyter
      numpy
      matplotlib
      ipympl
    ]);
    vscodeWithExtensions = pkgs.vscode-with-extensions.override {
      vscodeExtensions = with pkgs.vscode-extensions; [
        ms-python.python
        ms-toolsai.jupyter
      ];
    };
  in
  {
    devShells.${system}.default = pkgs.mkShell {
      packages = with pkgs; [
        vscodeWithExtensions
        pythonWithPackages
      ];

    };
  };
}
```

Then create a jupyter notebook with following python code : 
```
import numpy as np
import matplotlib.pyplot as plt
%matplotlib widget
x = np.linspace(0, 10, 500)
y = np.sin(x)
plt.plot(x, y)
```

### Expected behaviour

I can interact with the graph (zoom and pan) just like in jupyter lab

### Screenshots

_No response_

### Relevant log output

```console
Seen in sharedprocess.log :

2026-03-10 14:58:01.139 [error] Error: Unable to write file '/nix/store/saavzf092r3g2fmjn82v0xw94h2a6c68-vscode-extensions/share/vscode/extensions/ms-toolsai.jupyter/package.json' (Unknown (FileSystemError): Error: EROFS: read-only file system, open '/nix/store/saavzf092r3g2fmjn82v0xw94h2a6c68-vscode-extensions/share/vscode/extensions/ms-toolsai.jupyter/package.json')
    at Zh.writeFile (file:///nix/store/axz721fxdbw4v2hp2ihd4v17ggvyz2xf-vscode-1.109.5/lib/vscode/resources/app/out/vs/code/electron-utility/sharedProcess/sharedProcessMain.js:74:87825)
    at async $f.updateManifestMetadata (file:///nix/store/axz721fxdbw4v2hp2ihd4v17ggvyz2xf-vscode-1.109.5/lib/vscode/resources/app/out/vs/code/electron-utility/sharedProcess/sharedProcessMain.js:74:37179)
    at async file:///nix/store/axz721fxdbw4v2hp2ihd4v17ggvyz2xf-vscode-1.109.5/lib/vscode/resources/app/out/vs/code/electron-utility/sharedProcess/sharedProcessMain.js:74:76587
    at async Promise.all (index 2)
    at async Jh.I (file:///nix/store/axz721fxdbw4v2hp2ihd4v17ggvyz2xf-vscode-1.109.5/lib/vscode/resources/app/out/vs/code/electron-utility/sharedProcess/sharedProcessMain.js:74:76456)
    at async Jh.cleanUp (file:///nix/store/axz721fxdbw4v2hp2ihd4v17ggvyz2xf-vscode-1.109.5/lib/vscode/resources/app/out/vs/code/electron-utility/sharedProcess/sharedProcessMain.js:74:69272)
    at async Gh.cleanUp (file:///nix/store/axz721fxdbw4v2hp2ihd4v17ggvyz2xf-vscode-1.109.5/lib/vscode/resources/app/out/vs/code/electron-utility/sharedProcess/sharedProcessMain.js:74:63674)
```

### Additional context

I'm suspecting this is because some javascripts need to be downloaded from the internet (from jsdelivr.com or unpkg.com) and stored on disk. Probably the extension tries to write these files in the nix store.


### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.6561.1267bb4920d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, plasma-manager"`
 - nixpkgs: `/nix/store/k7lxv12srafdbj7qwr89yhfwg0c7c1yq-nixos-25.11/nixos`


### Notify maintainers

@jraygauthier 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498630
