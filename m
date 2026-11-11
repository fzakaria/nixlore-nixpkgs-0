From: "nguyenhung1903" <nguyenhung1903@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VSCODE: Build vscode version 1.440 failed on nixos 26.05
Date: Wed, 11 Nov 2026 23:21:10 +0000
Message-ID: <586964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586964
X-GitHub-Login: nguyenhung1903
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Hi everyone,
I found one path of rg is confusing in the current vscode build. 

line 478 -> 495
`          ripgrepPath =
            if lib.versionAtLeast vscodeVersion "1.122.0" then
              "@vscode/ripgrep-universal/bin/${ripgrepSystem}/rg"
            else
              "@vscode/ripgrep/bin/rg";

          vscodeRipgrep = "${nodeModulesPath}/${ripgrepPath}";
        in
        if !useVSCodeRipgrep then
          ''
            rm ${vscodeRipgrep}
            ln -s ${ripgrep}/bin/rg ${vscodeRipgrep}
          ''
        else
          ''
            chmod +x ${vscodeRipgrep}
          ''
      );`

error when build this: 
`➜ nix log /nix/store/v3db55bv47zfj5dh79iz7x636c5l7h0g-vscode-1.144.0.drv Running phase: unpackPhase @nix { "action": "setPhase", "phase": "unpackPhase" } unpacking source archive /nix/store/nddxnzrjcnlyx5d414506qnq0da0xqb9-VSCode_1.144.0_linux-x64.tar.gz source root is VSCode-linux-x64 setting SOURCE_DATE_EPOCH to timestamp 1793133762 of file "VSCode-linux-x64/bin/copilot-shim/copilot" Running phase: patchPhase @nix { "action": "setPhase", "phase": "patchPhase" } rm: cannot remove 'resources/app/node_modules/@vscode/ripgrep/bin/rg': No such file or directory`

Error:  rm: cannot remove 'resources/app/node_modules/@vscode/ripgrep/bin/rg': No such file or directory

I have to change the path in the home-manager > vscode.nix file to change the path from 
 "@vscode/ripgrep/bin/rg";
to  
"@vscode/ripgrep-universal/bin/${ripgrepSystem}/rg"


my vscode.nix file: 
`
{ pkgs, ... }:

{
  home.packages = [
    ((pkgs.vscode.override {
      commandLineArgs = "--locale=ja";
    }).overrideAttrs (old: {
      # Work around the old ripgrep path in nixos-26.05
      # for VS Code >= 1.122.
      postPatch = pkgs.lib.replaceStrings
        [ "resources/app/node_modules/@vscode/ripgrep/bin/rg" ]
        [ "resources/app/node_modules/@vscode/ripgrep-universal/bin/linux-x64/rg" ]
        (old.postPatch or "");
    }))
  ];
}
`   
ref: https://sonohen.net/posts/2026/11/07/

This is help me to build vscode and update nixos.

### Steps to reproduce

Step 1: run command:  `nix flake update`
Step 2: run update 
Step 3: VScode cannot build 
---
*Finding solution to fix that for several days

### Minimal reproducer

```nix

```

### Expected behaviour

Build VSCODE 1.440 is okay and can build the nixos 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.05 (Yarara), 26.05.20261108.ac588ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/7sa2x9c9566lfxkaxs36n3z4yayl5cy4-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/586964
