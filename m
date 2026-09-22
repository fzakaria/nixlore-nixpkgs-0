From: "captainepoch" <captainepoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscodium: fails to build latest release
Date: Tue, 22 Sep 2026 16:07:04 +0000
Message-ID: <565909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565909
X-GitHub-Login: captainepoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Overriding the VSCode pkg to use VSCodium fetched from GitHub fails building because of something from node.

The error is:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/2bi5qr9l72vjm545hjwnf8p33psz4s3m-VSCodium-linux-x64-1.135.06055.tar.gz
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1788943838 of file "./bin/codium-tunnel"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
rm: cannot remove 'resources/app/node_modules/@vscode/ripgrep/bin/rg': No such file or directory
```

### Steps to reproduce

1. Get VSCodium from GitHub:
```
  nixpkgs.config.packageOverrides = pkgs: {
    # VSCodium (Latest GitHub release)
    vscodium = pkgs.vscodium.overrideAttrs (oldAttrs: {
      version = "1.135.06055";
      src = pkgs.fetchurl {
        url = "https://github.com/VSCodium/vscodium/releases/download/1.135.06055/VSCodium-linux-x64-1.135.06055.tar.gz";
        hash = "sha256-wJ2KyN1/UrCe4VnuJLRAVB39j5N6D2+IzEKMeOSO4fI=";
      };

      postFixup = (oldAttrs.postFixup or "") + ''
        rm -rf $out/lib/vscode/resources/app/extensions/microsoft-authentication
      '';
    });
  };
```

2. Install VSCodium as follows:
```
  environment.systemPackages = with pkgs; [
    (vscode-with-extensions.override {
      vscode = vscodium;
      vscodeExtensions =
        with vscode-extensions;
        [
          xaver.clang-format
        ]
        ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
          {
            name = "autopep8";
            publisher = "ms-python";
            version = "2025.3.13231724";
            sha256 = "sha256-f2XfUincaNNClmP4pLnmIbYpgqINpJqa2WcHbKC6GOg=";
          }
        ];
    })
  ];

### Expected behaviour

VSCodium gets updated to the last release (https://github.com/VSCodium/vscodium/releases/tag/1.135.06055 at the moment of this report).

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/2bi5qr9l72vjm545hjwnf8p33psz4s3m-VSCodium-linux-x64-1.135.06055.tar.gz
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1788943838 of file "./bin/codium-tunnel"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
rm: cannot remove 'resources/app/node_modules/@vscode/ripgrep/bin/rg': No such file or directory
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.6, NixOS, 26.05 (Yarara), 26.05.20260920.6d663c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/ihnfnpqlphm2wpk2lph27flw9h0ypzbx-source`
```

### Notify maintainers

@bobby285271 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/565909
