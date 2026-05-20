From: "Shiven0504" <Shiven0504@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust-analyzer: excessive memory usage on Windows WSL2 with large Cargo workspaces
Date: Wed, 20 May 2026 11:11:57 +0000
Message-ID: <522209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522209
X-GitHub-Login: Shiven0504
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

rust-analyzer consumes excessive memory (>8GB) when analyzing large Cargo workspaces on WSL2, eventually triggering OOM killer or becoming unresponsive. The issue appears specific to the nixpkgs-distributed rust-analyzer binary and does not occur with the same severity when using rustup-installed rust-analyzer.

### Steps to reproduce

1. Install rust-analyzer via nixpkgs on WSL2 (Ubuntu 22.04):
```bash
   nix-env -iA nixpkgs.rust-analyzer
```

2. Clone a large Cargo workspace project (e.g., 5+ crates with heavy dependencies):
```bash
   git clone https://github.com/solana-labs/solana
   cd solana
```

3. Open the workspace in Neovim with rust-analyzer LSP configured:
```bash
   nvim src/main.rs
```

4. Monitor memory usage:
```bash
   watch -n 1 'ps aux | grep rust-analyzer'
```


### Expected behaviour

## Expected behavior

rust-analyzer should stabilize memory usage below 2-3GB for typical large Rust workspaces, similar to behavior with rustup-installed binaries.

## Actual behavior

Memory usage climbs continuously, reaching 6-8GB+ within minutes of opening the workspace. On WSL2 with 8GB allocated, this triggers OOM killer or system freezes.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

**System information:**

`$ nix-shell -p nix-info --run "nix-info -m"`
system: "x86_64-linux"
host os: Linux 5.15.146.1-microsoft-standard-WSL2, Ubuntu, 22.04.3 LTS (Jammy Jellyfish)
multi-user?: yes
sandbox: yes
version: nix-env (Nix) 2.18.1
channels(root): "nixpkgs"
nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixpkgs

`$ rust-analyzer --version`
rust-analyzer 1.78.0 (9b00956e5 2024-04-29)

### System metadata


**Workspace details:**
- Cargo workspace with 7 crates
- Total dependencies: ~300+ crates
- Uses proc macros extensively (tokio, serde, syn)

**Comparison:**
Installing via rustup (`rustup component add rust-analyzer`) results in stable ~1.5GB memory usage on the same workspace.

**Possible causes:**
- Nixpkgs rust-analyzer might be missing optimization flags
- LSP server configuration differences in nixpkgs packaging
- WSL2-specific issue with nix store mounts affecting file watching

### Notify maintainers

@lilyinstarlight @Mic92 @SuperSandro2000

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
GitHub: https://github.com/NixOS/nixpkgs/issues/522209
