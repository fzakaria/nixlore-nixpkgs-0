From: "damhiya" <damhiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overriding version does not work for several coqPackages
Date: Fri, 24 Apr 2026 09:12:13 +0000
Message-ID: <513029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513029
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages defined in `coqPackages` reexport corresponding package from `rocqPackages`. See [stdpp](https://github.com/NixOS/nixpkgs/blob/03ab2390a14960cfd1f66e2ac72f3f966058fbb6/pkgs/development/coq-modules/stdpp/default.nix#L58-L63) for example.

However, this pattern of writing Coq derivations blocks overriding package version. Consider `coqPackages_9_0.stdpp.override { version = "1.12.0"; }`. This expression will internally invoke `stdpp` from `rocqPackages`, which does not contain hash for version "1.12.0".

Branching based on package version instead of existence of package in `rocqPackages` could be a solution.
For example, change `coq.rocqPackages ? stdpp` into `version >= 1.13.0` in the following code.
https://github.com/NixOS/nixpkgs/blob/03ab2390a14960cfd1f66e2ac72f3f966058fbb6/pkgs/development/coq-modules/stdpp/default.nix#L59

List of (currently) relevant packages:
* bignums
* hierarchy-builder
* iris
* mathcomp
* mathcomp-analysis
* mathcomp-bigenough
* mathcomp-finmap
* parseque
* relation-algebra
* coq-elpi
* stdlib
* stdpp
* vsrocq-language-server

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513029
