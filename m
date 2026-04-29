From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: remove unused let bindings and @args
Date: Wed, 29 Apr 2026 02:07:05 +0000
Message-ID: <514611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514611
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Created by running treefmt with the following patch (which I won't apply to ci/default.nix quite yet, as there are still a few that I'm not making part of this PR).

This also removes the `@args` from some unused `{...}@args`.

Patch
```diff
diff --git a/ci/default.nix b/ci/default.nix
index 2be2a17c6f2c..0b403c7f953a 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -65,6 +65,13 @@ let
           "pkgs/*"
         ];

+        programs.deadnix = {
+          enable = true;
+          no-lambda-arg = true;
+          no-lambda-pattern-names = true;
+          no-underscore = true;
+        };
+
         programs.keep-sorted.enable = true;

         # This uses nixfmt underneath, the default formatter for Nix code.
```## Things done

- [ ] Should be 0 rebuilds of normal packages (may need to rebuild manual?)
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/514611
base-commit: 0009d960acfb7692d013e965a658d33223057b65
