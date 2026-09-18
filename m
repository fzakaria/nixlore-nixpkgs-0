From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/30] treewide: disable python bulk updater for monorepo pytest-dev/pytest-asyncio
Date: Fri, 18 Sep 2026 19:12:14 +0000
Message-ID: <564691.patch.e429843d31aa@nixpkgs.nixlore.dev>
In-Reply-To: <564691@nixpkgs.nixlore.dev>
References: <564691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564691/commits/e429843d31aa9e25da826b6f0f8f33887dff3b50
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-asyncio/0.nix       | 6 +++++-
 pkgs/development/python-modules/pytest-asyncio/default.nix | 6 +++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-asyncio/0.nix b/pkgs/development/python-modules/pytest-asyncio/0.nix
index 84b0a933a5d2..d3a6441ef812 100644
--- a/pkgs/development/python-modules/pytest-asyncio/0.nix
+++ b/pkgs/development/python-modules/pytest-asyncio/0.nix
@@ -36,7 +36,11 @@ buildPythonPackage rec {
   '';
 
   doCheck = false;
-  passthru.tests.pytest = callPackage ./tests.nix { };
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    tests.pytest = callPackage ./tests.nix { };
+  };
 
   pythonImportsCheck = [ "pytest_asyncio" ];
 
diff --git a/pkgs/development/python-modules/pytest-asyncio/default.nix b/pkgs/development/python-modules/pytest-asyncio/default.nix
index a166439fdac9..9a295b067093 100644
--- a/pkgs/development/python-modules/pytest-asyncio/default.nix
+++ b/pkgs/development/python-modules/pytest-asyncio/default.nix
@@ -42,7 +42,11 @@ buildPythonPackage rec {
   '';
 
   doCheck = false;
-  passthru.tests.pytest = callPackage ./tests.nix { };
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    tests.pytest = callPackage ./tests.nix { };
+  };
 
   pythonImportsCheck = [ "pytest_asyncio" ];
 
