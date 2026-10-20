From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.scipp: pin pybind11 dependency
Date: Tue, 20 Oct 2026 11:56:30 +0000
Message-ID: <576369.patch.9bba07bc4c8d@nixpkgs.nixlore.dev>
In-Reply-To: <576369@nixpkgs.nixlore.dev>
References: <576369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576369/commits/9bba07bc4c8d9b7bfebf8889df9c75fffadd553c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipp/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scipp/default.nix b/pkgs/development/python-modules/scipp/default.nix
index 59398c8c3a30..fa58c706cf59 100644
--- a/pkgs/development/python-modules/scipp/default.nix
+++ b/pkgs/development/python-modules/scipp/default.nix
@@ -36,6 +36,15 @@
   hypothesis,
 }:
 
+let
+  # https://github.com/scipp/scipp/blob/v26.9.0/pyproject.toml#L7-L10
+  pybind11' = pybind11.overridePythonAttrs (old: {
+    version = "3.0.4";
+    src = old.src.override {
+      hash = "sha256-QZKnIOopEDsiRFkc1qQ+DaDHoTNuEEgQVeiAL0sQqak=";
+    };
+  });
+in
 buildPythonPackage (finalAttrs: {
   pname = "scipp";
   version = "26.9.0";
@@ -73,7 +82,7 @@ buildPythonPackage (finalAttrs: {
     boost
     eigen
     gtest
-    pybind11
+    pybind11'
     units-llnl.passthru.top-level
     onetbb
   ];
@@ -102,6 +111,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Multi-dimensional data arrays with labeled dimensions";
     homepage = "https://scipp.github.io";
+    changelog = "https://github.com/scipp/scipp/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ doronbehar ];
   };
