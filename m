From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiorwlock: fix build
Date: Sat, 11 Oct 2025 20:12:03 +0000
Message-ID: <451110.patch.8fc59bef52ad@nixpkgs.nixlore.dev>
In-Reply-To: <451110@nixpkgs.nixlore.dev>
References: <451110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451110/commits/8fc59bef52ad8d5335493be610f895ea741c6559
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiorwlock/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/aiorwlock/default.nix b/pkgs/development/python-modules/aiorwlock/default.nix
index 9139bd1de4ef..4266a374b7ee 100644
--- a/pkgs/development/python-modules/aiorwlock/default.nix
+++ b/pkgs/development/python-modules/aiorwlock/default.nix
@@ -5,6 +5,7 @@
   pytest-asyncio,
   pytestCheckHook,
   poetry-core,
+  fetchpatch,
 }:
 
 buildPythonPackage rec {
@@ -21,6 +22,15 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
+  patches = [
+    # Fix cross-event-loop race condition in lock acquisition
+    # https://github.com/aio-libs/aiorwlock/pull/503
+    (fetchpatch {
+      url = "https://github.com/aio-libs/aiorwlock/commit/05608d401e4a68c69c6b9f421dd20535a9dbe523.patch?full_index=1";
+      hash = "sha256-97c6Li6nq7ViNvUIdPL8f/ATOSsmiAMaJeBFj+jPJcM=";
+    })
+  ];
+
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
