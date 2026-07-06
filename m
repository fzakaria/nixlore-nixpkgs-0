From: "Catmaniscatlord" <Catmaniscatlord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jupyterlab: Broke due to application dir error
Date: Mon, 06 Jul 2026 17:47:04 +0000
Message-ID: <539027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539027
X-GitHub-Login: Catmaniscatlord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Jupyter lab has a path setting that breaks, the expected behavior of the command
`jupyter lab path` is
```                                                                                    
Application directory:   /nix/store/lw05q9kjyb7w7hv5bmvbv7m36yv42adn-python3.13-jupyterlab-4.5.7/share/jupyter/lab
```
However, currently in unstable the output is

```                                                                                    
Application directory:  /home/david/jupyter/$out/share/jupyter/lab
```



### Steps to reproduce

create a directory called jupyter and put in the following flake, using the most recent version of nispkgs unstable
Try to run jupyter lab and it will fail

This is my notebook config file:
[jupyter_notebook_config.py](https://github.com/user-attachments/files/29713161/jupyter_notebook_config.py)

This is the flake
[flake.nix.txt](https://github.com/user-attachments/files/29713248/flake.nix.txt)

### Expected behaviour

The expeccted behvior is provided above with the bug report

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The commit that this bug begins to appear in is 
[python3Packages.jupyterlab: 4.5.7 -> 4.5.8](https://github.com/NixOS/nixpkgs/commit/a2236790a8d20d4ae88c996f353a339ed12d8308)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.05 (Yarara), 26.05.20260703.3d3618a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/3b2nk1mqf8fw2pvai279vzxnrxiaabb9-source`

### Notify maintainers


@GaetanLepage 
@natsukium 
@thomasjm 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/539027
