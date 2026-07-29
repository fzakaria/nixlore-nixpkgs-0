From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] nixos-vars: also replace `nix_vars` -> `nixos_vars`
Date: Wed, 29 Jul 2026 18:52:30 +0000
Message-ID: <547171.patch.d050f9da0f10@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/d050f9da0f102d984d2fc4797f268ed02f4636ff
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should've thought about this last time
---
 pkgs/by-name/ni/nixos-vars/README.md          | 2 +-
 pkgs/by-name/ni/nixos-vars/package.nix        | 2 +-
 pkgs/by-name/ni/nixos-vars/src/pyproject.toml | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/README.md b/pkgs/by-name/ni/nixos-vars/README.md
index 6bccda707dc4..ae66030860cd 100644
--- a/pkgs/by-name/ni/nixos-vars/README.md
+++ b/pkgs/by-name/ni/nixos-vars/README.md
@@ -270,7 +270,7 @@ The CLI does accept pre-evaluated configurations (like one would, for example, e
 
 Once the configuration is evaluated, the CLI will extract the data it needs into a Nix attrset that can be directly serialized as JSON (this implies the package set-reliant script functions are evaluated with the host package set as an argument, for example) before being taken in by the Python code.
 
-This is done by calling to the so-called [`jsonify.nix`](./nix_vars/nix/jsonify.nix) function (proper name TBD). If we were to assign a type signature to the aforementioned function, it would look something like this:
+This is done by calling to the so-called [`jsonify.nix`](./nixos_vars/nix/jsonify.nix) function (proper name TBD). If we were to assign a type signature to the aforementioned function, it would look something like this:
 
 ```
 jsonify : { config, pkgsTarget ? null, pkgsHost ? null } -> VarsConfiguration
diff --git a/pkgs/by-name/ni/nixos-vars/package.nix b/pkgs/by-name/ni/nixos-vars/package.nix
index 2a6bacee1b7e..54eecc33d491 100644
--- a/pkgs/by-name/ni/nixos-vars/package.nix
+++ b/pkgs/by-name/ni/nixos-vars/package.nix
@@ -38,7 +38,7 @@ python3Packages.buildPythonApplication {
   };
 
   # This is perhaps not a good idea?
-  passthru.jsonify = import ./src/nix_vars/nix/jsonify.nix;
+  passthru.jsonify = import ./src/nixos_vars/nix/jsonify.nix;
 
   meta = {
     description = "NixOS secret management abstraction";
diff --git a/pkgs/by-name/ni/nixos-vars/src/pyproject.toml b/pkgs/by-name/ni/nixos-vars/src/pyproject.toml
index 42997e8b3420..13ae096c7d97 100644
--- a/pkgs/by-name/ni/nixos-vars/src/pyproject.toml
+++ b/pkgs/by-name/ni/nixos-vars/src/pyproject.toml
@@ -6,4 +6,4 @@ version = "0.1.0"
 nixos-vars = "nixos_vars.cli:main"
 
 [tool.setuptools.package-data]
-nix_vars = ["nix/*"]
+nixos_vars = ["nix/*"]
