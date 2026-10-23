From: "GooseRooster" <GooseRooster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flatpak: D-Bus .service exports hardcode /run/current-system/sw/bin/flatpak, breaking non-NixOS hosts
Date: Fri, 23 Oct 2026 20:15:06 +0000
Message-ID: <578024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578024
X-GitHub-Login: GooseRooster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Hi there,

nixpkgs' binary-path.patch hardcodes /run/current-system/sw/bin/flatpak for .service exports in common/flatpak-dir.c. The Nix-built libflatpak bakes that literal in, so on a non-NixOS host Flatpak writes an Exec path that doesn't exist. D-Bus activation fails with 203/EXEC; flatpak run from a terminal still works.



### Steps to reproduce

tested rev 55bfb4d7437bd4e09ab7cba58a43bd68eb310044 (also present on stable)

Steps to reproduce:
1. On non-NixOS (e.g. Fedora Silverblue 44), install a DBusActivatable=true app using the Nix-built flatpak, e.g. nix run nixpkgs#flatpak -- --user install flathub io.gitlab.adhami3310.Impression, or via nix-flatpak's HM module.
2. grep '^Exec=' ~/.local/share/flatpak/exports/share/dbus-1/services/io.gitlab.adhami3310.Impression.service → /run/current-system/sw/bin/flatpak run ...
3. Launch from the desktop entry: nothing. flatpak run io.gitlab.adhami3310.Impression: works.

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/55bfb4d7437bd4e09ab7cba58a43bd68eb310044";
  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    { packages.${system}.default = pkgs.flatpak; };
}
out=$(nix build --no-link --print-out-paths .#default)
strings "$out/lib/libflatpak.so.0" | grep /run/current-system
# /run/current-system/sw/bin/flatpak
```

### Expected behaviour

.service Exec should use a path valid on the host (the flatpak store path, or honor FLATPAK_BINARY), so D-Bus activation works off NixOS.

### Screenshots

_No response_

### Relevant log output

```console
dbus-:1.2-io.gitlab.adhami3310.Impression@0.service: Unable to locate executable '/run/current-system/sw/bin/flatpak': No such file or directory
... Failed at step EXEC spawning /run/current-system/sw/bin/flatpak: No such file or directory
... Main process exited, code=exited, status=203/EXEC
```

### Additional context

Note on host os below: Custom fedora atomic image, based on Silverblue.

AI tools were used for debugging/research and drafting; I reviewed and verified all claims and remain accountable for this report.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.11-200.fc44.x86_64, Fedora Atomic, 44 (silver-hour), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/z4xg2jq2qzz0cky14s0ai69n8nqqd5b5-source`

### Notify maintainers

@getchoo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/578024
