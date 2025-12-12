From: "bdudelsack" <bdudelsack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: capacities: .desktop file has incorrect Exec path (AppRun instead of capacities)
Date: Fri, 12 Dec 2025 10:07:28 +0000
Message-ID: <470108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470108
X-GitHub-Login: bdudelsack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The capacities package installs a .desktop file with `Exec=AppRun --no-sandbox %U`, which doesn't work because `AppRun` is an AppImage-internal command that doesn't exist in the Nix store path.

### Steps to reproduce

  1. Install capacities: `nix profile install nixpkgs#capacities`
  2. Try to launch from application menu/launcher
  3. Nothing happens

### Expected behaviour

  The .desktop file should have `Exec=capacities --no-sandbox %U` so the application can be launched from desktop environments.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

  **Current .desktop content:**
  [Desktop Entry]
  Name=Capacities
  Exec=AppRun --no-sandbox %U
  ...

  **Suggested fix in `package.nix`:**

  Replace the simple `install` command with a sed substitution:

  ```nix
  install -m 444 -D ${appimageContents}/capacities.desktop $out/share/applications/capacities.desktop
  substituteInPlace $out/share/applications/capacities.desktop \
    --replace-fail "Exec=AppRun" "Exec=capacities"
```

### System metadata

  - Package: capacities
  - Version: 1.52.6
  - System: x86_64-linux

### Notify maintainers

cc @redyf 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470108
