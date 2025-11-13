From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Repeated Evaluation Warnings for Some Derivations on Stable Channel
Date: Thu, 13 Nov 2025 00:45:25 +0000
Message-ID: <461093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461093
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `Nix` on `Arch Linux` with the `nixos-25.05` (stable) channel. Every `nix-*` operation (install/update) is going through a large number of evaluation warnings. They repeat many times and it happens every single time:

```shell
evaluation warning: The package set `androidndkPkgs_23b` has been renamed to `androidndkPkgs_23`.
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
evaluation warning: cudaPackages.cudaFlags is deprecated, use cudaPackages.flags instead
evaluation warning: cudaPackages.cudaVersion is deprecated, use cudaPackages.cudaMajorMinorVersion instead
```

Unsure if this is normal, or if they are meant to be fixed. Warnings should be displayed once per relevant deprecated attribute or package rename (or otherwise limited), not repeated many times.

## Additional Information

```shell
[x80486@uplink:~]$ nix-channel --list 
nixpkgs https://nixos.org/channels/nixos-25.05

[x80486@uplink:~]$ nix-shell -p nix-info --run "nix-info -m"
these 48 paths will be fetched (79.4 MiB download, 375.4 MiB unpacked):
...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57-1-lts, Arch Linux, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) nix-2.32.4`
 - nixpkgs: `/nix/store/1fzf1m6r01y9ssj72kkyf5l8hfyx8hlz-nixpkgs-25.05/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461093
