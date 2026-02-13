From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-kernels: expose kernel manual pages (linux-manual) in packagesFor
Date: Fri, 13 Feb 2026 10:31:34 +0000
Message-ID: <490073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490073
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Is your feature request related to a problem? Please describe.

Currently, it is difficult to install the man pages that correspond exactly to the running kernel version.

While the generic `linux-manual` package is available, it ignores the current configuration, which may not align perfectly with the specific kernel version or headers defined in `boot.kernelPackages`. Users running specific LTS kernels or hardened variants often want documentation that matches their exact build.

### Describe the solution you'd like

I propose adding `linux-manual` (or an equivalent attribute, e.g., `manual`) under the `packagesFor` function in `pkgs/top-level/linux-kernels.nix`.

This would expose the manual as a standard attribute of the kernel package set. Users could then easily add the correct documentation to their system configuration using the existing `boot.kernelPackages` abstraction:

```nix
environment.systemPackages = [
  boot.kernelPackages.manual
];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490073
