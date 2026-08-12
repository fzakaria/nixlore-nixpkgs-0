From: "Rua" <Rua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ironwail: Can't find ironwail.pak
Date: Wed, 12 Aug 2026 16:58:53 +0000
Message-ID: <551949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551949
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Ironwail can't find the `ironwail.pak` file that is supposed to be included with the installation.

### Steps to reproduce

- Run `ironwail` in any directory that is not the Nix store installation location of `ironwail.pak`.

### Expected behaviour

- It should find `ironwail.pak` and display the "mods" item in the main menu.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The `ironwail.pak` file contains, among other things, the graphics for the "mods" item on the main page. The engine gracefully falls back to hiding "mods" inside the "options" menu if it can't find the graphics. That means you can tell if it found the file or not, by the presence of "mods" in the main menu.

If I run the game in a terminal, within the directory containing where `ironwail.pak` is installed in the Nix store (e.g. /nix/store/12rmcjp9x5h163a5725qc0jcd4wziz17-ironwail-0.8.1/share/quake) then the file is found and the "mods" item is visible. Running the game from any other directory makes the menu item disappear.

I believe the root cause is that Ironwail, like the original Quake engine and its descendants, uses the location of the executable as a search directory for its files. But Nixpkgs installs them in different locations:
https://github.com/NixOS/nixpkgs/blob/dce0780b0c3cc2c3a8040d68fb6db4d4dbc94f89/pkgs/by-name/ir/ironwail/package.nix#L71-L76

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.43, NixOS, 26.05 (Yarara), 26.05.20260809.fcb8fcd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/3q3nxq654mkwc8gdis90hm8y3ns17rdh-source`


### Notify maintainers

@necrophcodr 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/551949
