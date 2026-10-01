From: "ulic-youthlic" <ulic-youthlic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: {h,ste}elix: Haskell grammar causes heap corruption
Date: Thu, 01 Oct 2026 12:25:44 +0000
Message-ID: <569011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569011
X-GitHub-Login: ulic-youthlic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Opening haskell source file, which begins with a `LANGUAGE` pragma, can crash Helix/Steelix:
```
corrupted size vs. prev_size
```
### Steps to reproduce

1. Install helix or steelix from nixpkgs after gcc v16.
2. Rename [Chapter03.txt](https://github.com/user-attachments/files/32911487/Chapter03.txt) to Chapter03.hs.
3. Open the file with steelix or helix.

### Expected behaviour

Able to open and edit files normally

### Screenshots

https://github.com/user-attachments/assets/bc325075-4f90-4ecf-9132-c92567a62027

### Relevant log output
```console
corrupted size vs. prev_size
fish: Job 1, 'hx src/Chapter03.hs' terminated by signal SIGABRT (Abort)
```
### Additional context

After my debugging, the issue lies in a heap corruption that occurs when the tree-sitter-haskell parser processes the LANGUAGE pragma in the file header, causing helix to crash. This bug is already known to the tree-sitter-haskell upstream and has been fixed; however, neither `helix-editor/helix/master` nor `mattwparas/helix/steel-event-system` have updated the haskell grammar source. Consequently, this issue persists in nixpkgs.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.2.8-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20260929.b4fd65b-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/8gyxphaiinb52332399jqxg7s56kb3pj-source`

### Notify maintainers

@aciceri @Ra77a3l3-jar @90-008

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
GitHub: https://github.com/NixOS/nixpkgs/issues/569011
