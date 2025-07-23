From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.chromadb: disable flaky tests
Date: Wed, 23 Jul 2025 22:39:57 +0000
Message-ID: <427892.patch.0a9bcf77251c@nixpkgs.nixlore.dev>
In-Reply-To: <427892@nixpkgs.nixlore.dev>
References: <427892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427892/commits/0a9bcf77251cc0085c2e49fd72a6d554caffa28e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happens when two copies are running simultaneously and a test calls through to chromadb/api/shared_system_client.py
---
 pkgs/development/python-modules/chromadb/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index ac363b290e78..8efba3b0d97a 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -57,6 +57,7 @@
   pytestCheckHook,
   sqlite,
   starlette,
+  writableTmpDirAsHomeHook,
 
   # passthru
   nixosTests,
@@ -165,6 +166,7 @@ buildPythonPackage rec {
     pytestCheckHook
     sqlite
     starlette
+    writableTmpDirAsHomeHook
   ];
 
   # Disable on aarch64-linux due to broken onnxruntime
@@ -238,6 +240,10 @@ buildPythonPackage rec {
 
     # Cannot find protobuf file while loading test
     "chromadb/test/distributed/test_log_failover.py"
+
+    # ValueError: An instance of Chroma already exists for ephemeral with different settings
+    "chromadb/test/test_chroma.py"
+    "chromadb/test/ef/test_multimodal_ef.py"
   ];
 
   __darwinAllowLocalNetworking = true;
