From: "vaporif" <vaporif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.vadimcn.vscode-lldb: assumes Xcode installed, fails with Command Line Tools only
Date: Sun, 25 Jan 2026 00:33:48 +0000
Message-ID: <483511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483511
X-GitHub-Login: vaporif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

  1. Install Command Line Tools only (xcode-select --install), without full Xcode
  2. Add vscode-extensions.vadimcn.vscode-lldb.adapter to your Nix environment
  3. Try to debug a Rust/C/C++ program using codelldb (e.g., via nvim-dap or VS Code)
  4. Debugging fails with error: executable doesn't exist: '(empty)'

### Steps to reproduce

The vscode-extensions.vadimcn.vscode-lldb.adapter assumes Xcode's debugserver path, ignoring Command Line Tools location. The Nix wrapper script hardcodes
  LLDB_DEBUGSERVER_PATH to the Xcode path:

  /Applications/Xcode.app/Contents/SharedFrameworks/LLDB.framework/Versions/A/Resources/debugserver

  This path doesn't exist when using Command Line Tools, where debugserver is located at:

  /Library/Developer/CommandLineTools/Library/PrivateFrameworks/LLDB.framework/Versions/A/Resources/debugserver

When debugserver is missing, using codelldb you'd get cryptic lldb error message: executable doesn't exist: '(empty)'

### Expected behaviour

Wrapper script should detect and use debugserver from Command Line Tools when Xcode is not installed, and show a clear error message if neither is available.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

https://github.com/NixOS/nixpkgs/blob/60f9d776547020ff3be5a2cfbd0a457fddd88ecc/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/adapter.nix#L16-L20

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/fky7wjvjv3dwrivwjssk4mxgcvkhlxir-source`

### Notify maintainers
@r4v3n6101 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483511
