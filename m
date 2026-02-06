From: "ynty" <ynty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-with-extensions: Application Bundle for macOS is x64-only even on aarch64-darwin (Apple Silicon Mac)
Date: Fri, 06 Feb 2026 06:12:29 +0000
Message-ID: <487538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487538
X-GitHub-Login: ynty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Application Bundle for macOS is x64-only even on aarch64-darwin (Apple Silicon Mac), and macOS will ask to install Rosetta 2.

### Steps to reproduce

On Apple Silicon Macs, add either of the following to `environment.systemPackages`:

A. From [NixOS Wik](https://nixos.wiki/wiki/Visual_Studio_Code#Extensions)i:
```nix
with pkgs; [
  (vscode-with-extensions.override {
    vscodeExtensions = with vscode-extensions; [
      bbenoist.nix
      ms-python.python
      ms-azuretools.vscode-docker
      ms-vscode-remote.remote-ssh
    ] ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
      {
        name = "remote-ssh-edit";
        publisher = "ms-vscode-remote";
        version = "0.47.2";
        sha256 = "1hp6gjh4xp2m1xlm1jsdzxw9d8frkiidhph6nvl24d0h8z34w49g";
      }
    ];
  })
]
```
, or, B. just `pkgs.vscode-with-extensions`,

Then, `sudo darwin-rebuild switch --flake <flake-path> --option substituters "https://mirror.sjtu.edu.cn/nix-channels/store"`.

After that, open `/Applications/Nix Apps`, and you will get a message to install Rosetta 2, which means that an Intel-only version of Application Bundle is installed.

### Expected behaviour

A aarch64-native or universal application bundle should be installed, since VSCode has aarch64-native and universal version.

### Screenshots

> To open "Visual Studio Code", you need to install Rosetta.

https://github.com/user-attachments/assets/e34bc9ff-a1e8-40ec-ad04-c799a3c657af

### Relevant log output
```console

```
### Additional context

`flake.lock` file:
```json
{
  "nodes": {
    "brew-src": {
      "flake": false,
      "locked": {
        "lastModified": 1769363988,
        "narHash": "sha256-BiGPeulrDVetXP+tjxhMcGLUROZAtZIhU5m4MqawCfM=",
        "owner": "Homebrew",
        "repo": "brew",
        "rev": "d01011cac6d72032c75fd2cd9489909e95d9faf2",
        "type": "github"
      },
      "original": {
        "owner": "Homebrew",
        "ref": "5.0.12",
        "repo": "brew",
        "type": "github"
      }
    },
    "nix-darwin": {
      "inputs": {
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1768764703,
        "narHash": "sha256-5ulSDyOG1U+1sJhkJHYsUOWEsmtLl97O0NTVMvgIVyc=",
        "owner": "nix-darwin",
        "repo": "nix-darwin",
        "rev": "0fc4e7ac670a0ed874abacf73c4b072a6a58064b",
        "type": "github"
      },
      "original": {
        "owner": "nix-darwin",
        "ref": "master",
        "repo": "nix-darwin",
        "type": "github"
      }
    },
    "nix-homebrew": {
      "inputs": {
        "brew-src": "brew-src"
      },
      "locked": {
        "lastModified": 1769437432,
        "narHash": "sha256-8d7KnCpT2LweRvSzZYEGd9IM3eFX+A78opcnDM0+ndk=",
        "owner": "zhaofengli",
        "repo": "nix-homebrew",
        "rev": "a5409abd0d5013d79775d3419bcac10eacb9d8c5",
        "type": "github"
      },
      "original": {
        "owner": "zhaofengli",
        "repo": "nix-homebrew",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1769740369,
        "narHash": "sha256-xKPyJoMoXfXpDM5DFDZDsi9PHArf2k5BJjvReYXoFpM=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "6308c3b21396534d8aaeac46179c14c439a89b8a",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixpkgs-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nix-darwin": "nix-darwin",
        "nix-homebrew": "nix-homebrew",
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/wmxxiargs3lsjcfh7w01vi5pq7zmh658-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@eadwu @Synthetica9 @bobby285271 @johnrtitor @JeffLabonte @wetrustinprize

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487538
