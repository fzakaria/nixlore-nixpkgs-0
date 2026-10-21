From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fabric: 3.2.3 -> 3.2.3-unstable-2026-04-07
Date: Wed, 21 Oct 2026 14:46:15 +0000
Message-ID: <576874.patch.a079f53e788e@nixpkgs.nixlore.dev>
In-Reply-To: <576874@nixpkgs.nixlore.dev>
References: <576874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576874/commits/a079f53e788e9938b5cc2d231fd321e4dcfe117c
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package was marked broken in 2cc89a78d143 (python3Packages.fabric:
missing support for invoke >= 3, 2026-08-28), having actually been
broken by c1aaa60ea5f4 (python3Packages.invoke: 2.2.1 -> 3.0.3,
2026-08-26).  Resolve that breakage by updating to an unreleased version
of fabric that has support for invoke v3.

Alternatives considered:

- Creating a separate invoke_2 package pinned to a supported version.
  Per pkgs/README.md#versioning, we try to avoid that because of the
  additional maintenance burden.
- Patching fabric with the upstream commits that add support for v3.
  However, there are several commits in the upstream repository that may
  be relevant, and it's not trivially obvious which ones would be
  necessary, so taking all the commits up to this point seems safer.
- Relaxing the Python dependency checks.  I have not tested this, but
  invoke v3 adds some limited backwards-incompatible changes, and I
  didn't want to assume which of those might be used by fabric or by
  some downstream package that accesses invoke via importing fabric.

Fixes #575989.
---
 .../python-modules/fabric/default.nix            | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
index e56269a2a3d3..b2edc1a35c3b 100644
--- a/pkgs/development/python-modules/fabric/default.nix
+++ b/pkgs/development/python-modules/fabric/default.nix
@@ -13,17 +13,23 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "fabric";
-  version = "3.2.3";
+
+  # Using an unstable version to add support for invoke v3: Nixpkgs only
+  # provides that version, but fabric doesn't support invoke v3 in any released
+  # version.
+  # https://github.com/fabric/fabric/issues/2376
+  version = "3.2.3-unstable-2026-04-07";
+
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "fabric";
     repo = "fabric";
-    tag = version;
-    hash = "sha256-GbZQ6rFKQyJZXYfe9b4j6yjKgAB0ct8AD1xYG0yGZl8=";
+    rev = "cc098ad475dbbe2e10aba72692d83aee58919570";
+    hash = "sha256-Z1tGcjdLrzbqcbS6XwapSgDNpyLbBiO21yeqi7XhbpQ=";
   };
 
   build-system = [ setuptools ];
@@ -76,7 +82,5 @@ buildPythonPackage rec {
     license = lib.licenses.bsd2;
     maintainers = [ ];
     mainProgram = "fab";
-    # https://github.com/fabric/fabric/issues/2376
-    broken = lib.versionAtLeast invoke.version "3";
   };
 }
