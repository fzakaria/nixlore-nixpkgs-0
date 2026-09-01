From: "JostBrand" <JostBrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] citrix-workspace: explain in requireFile message why the mainline tarball fails
Date: Tue, 01 Sep 2026 17:37:41 +0000
Message-ID: <558864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558864
X-GitHub-Login: JostBrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description of changes

`citrix-workspace` tracks Citrix's GCC 11 technical preview (libsoup 3 / WebKitGTK 4.1). However, Citrix's main download page currently only links the GCC 8 mainline tarball (e.g. `linuxx64-gcc-8-26.04.10.1.tar.gz`), and old mainline releases have been removed from their site.

Right now, the `requireFile` error just points users to the general download portal, leading them to grab the incompatible GCC 8 tarball. When users force this tarball through the expression (or update the hash locally), it fails at runtime in a confusing way: the GCC 8 build expects libsoup 2 and a legacy WebKitGTK 4.0 stack, leading to heap corruption (`free(): invalid next size (fast)`) and authentication errors ("The authentication service could not be contacted"). The GCC 11 tech preview doesn't have this issue since it uses libsoup 3 and pairs properly with nixpkgs' `webkitgtk_4_1`.

This PR updates the `requireFile` error message to:

* Explicitly ask for the GCC 11 technical preview x86_64 tarball.
* Warn that the standard GCC 8 tarball from the primary download page will fail at runtime.

No packaging logic or hashes changed; message updates only.

### Testing

* Verified evaluation (`nix eval .#citrix-workspace.version`).
* Verified locally on NixOS: forcing the GCC 8 tarball reproduces the heap corruption and auth failure, while using the expected GCC 11 preview tarball works fine and allows login.

### Things done

* [x] Made sure the package evaluates (`nix eval ...#citrix-workspace.version`)
* [ ] Fits [[CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [[pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)
* [x] Commits follow [[CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) conventions

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558864
base-commit: 274c09b86b79125cf8d13889c4779f40f1efdaac
