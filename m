From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gitui
Date: Tue, 26 Aug 2025 07:54:32 +0000
Message-ID: <437040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437040
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
{
    config = {
      environment.systemPackages = with pkgs; [ gitui ];
    };
}
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305754523

### Relevant log output

```console
error: builder for '/nix/store/pa5r9f6lmfwqc54ly1k600njql1si3wh-gitui-0.27.0.drv' failed with exit code 101;
       last 25 log lines:
       >    Compiling gix-transport v0.44.0
       >    Compiling gix-odb v0.66.0
       >    Compiling gix-protocol v0.47.0
       >    Compiling gix-config v0.42.0
       >    Compiling gix-discover v0.37.0
       >    Compiling gix v0.69.1
       >    Compiling tui-textarea v0.7.0
       >    Compiling git2-hooks v0.4.0 (/build/source/git2-hooks)
       > error: associated constant `CREATE_NO_WINDOW` is never used
       >    --> git2-hooks/src/hookspath.rs:214:8
       >     |
       > 205 | trait CommandExt {
       >     |       ---------- associated constant in this trait
       > ...
       > 214 |     const CREATE_NO_WINDOW: u32 = 0x0800_0000;
       >     |           ^^^^^^^^^^^^^^^^
       >     |
       > note: the lint level is defined here
       >    --> git2-hooks/src/lib.rs:16:2
       >     |
       > 16  |     dead_code,
       >     |     ^^^^^^^^^
       >
       > error: could not compile `git2-hooks` (lib) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/pa5r9f6lmfwqc54ly1k600njql1si3wh-gitui-0.27.0.drv
error: 1 dependencies of derivation '/nix/store/20q4h6nnbm9sdcbsl0f4n29zy313gszw-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sm4x267dk9xhkh624ph34ghid3k029lz-nixos-system-donnager-25.11.20250825.3b9f00d.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.1, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

### Notify maintainers

@Br1ght0ne @yanganto @mfrw 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437040
