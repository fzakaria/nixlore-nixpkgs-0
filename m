From: "vinayakankugoyal" <vinayakankugoyal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pdf-parser: python version changes unexpectedly
Date: Tue, 06 Jan 2026 19:08:30 +0000
Message-ID: <477525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477525
X-GitHub-Login: vinayakankugoyal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I have the following nix.flake

```
{
  description = "CTF Environment";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true; 
        };

        pythonEnv = pkgs.python311.withPackages (ps: with ps; [
          pwntools
          requests
          ropper
          ipython
        ]);

      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            # --- Reverse Engineering ---
            ghidra
            binwalk
            
            # --- Network & Forensics ---
            nmap
            netcat-gnu
            wireshark-cli
            file
            unzip
            poppler-utils
            exiftool
            qpdf
            zsteg
            
            # --- Scripting ---
            pythonEnv
          ];

          shellHook = ''
            echo "🚩 CTF Environment Loaded!"
            echo "Python Version: $(python --version)"
          '';
        };
      }
    );
}
```

Upon running nix develop the python version printed is python 3.11

now I add pdf-parser to it
```diff
{
  description = "CTF Environment";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true; 
        };

        pythonEnv = pkgs.python311.withPackages (ps: with ps; [
          pwntools
          requests
          ropper
          ipython
        ]);

      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            # --- Reverse Engineering ---
            ghidra
            binwalk
            
            # --- Network & Forensics ---
            nmap
            netcat-gnu
            wireshark-cli
            file
            unzip
            poppler-utils
            exiftool
            qpdf
            zsteg
+          pdf-parser
            
            # --- Scripting ---
            pythonEnv
          ];

          shellHook = ''
            echo "🚩 CTF Environment Loaded!"
            echo "Python Version: $(python --version)"
          '';
        };
      }
    );
}
```

upon running `nix develop` the python version printed is 3.13. I suspect that this package is incorrectly handling python dependencies.

### Steps to reproduce

Please see the above report.

### Expected behaviour

python version should have been 3.11 (I think)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.33.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/k6laq49cmzqx2v71jyhs61j7imaafa62-nixpkgs/nixpkgs`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/477525
