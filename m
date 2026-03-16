From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] python313Packages.swh-journal: switch to `finalAttrs` pattern
Date: Mon, 16 Mar 2026 07:08:24 +0000
Message-ID: <500321.patch.70078e871350@nixpkgs.nixlore.dev>
In-Reply-To: <500321@nixpkgs.nixlore.dev>
References: <500321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500321/commits/70078e8713501597eecfd465b1d6be53d36403e1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-journal/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/swh-journal/default.nix b/pkgs/development/python-modules/swh-journal/default.nix
index a08459559606..c3088404113e 100644
--- a/pkgs/development/python-modules/swh-journal/default.nix
+++ b/pkgs/development/python-modules/swh-journal/default.nix
@@ -13,7 +13,7 @@
   pytest-mock,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "swh-journal";
   version = "2.0.0";
   pyproject = true;
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     group = "swh";
     owner = "devel";
     repo = "swh-journal";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ycTB7hSjTerJOd+nEv8HbM82vPAO8P1+xooy0oN4eHw=";
   };
 
@@ -62,4 +62,4 @@ buildPythonPackage rec {
     license = lib.licenses.gpl3Only;
     maintainers = [ ];
   };
-}
+})
