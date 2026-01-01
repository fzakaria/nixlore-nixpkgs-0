From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/53] python3Packages.langchain-tests: disable serdes test
Date: Thu, 01 Jan 2026 17:54:32 +0000
Message-ID: <475972.patch.036854b782ff@nixpkgs.nixlore.dev>
In-Reply-To: <475972@nixpkgs.nixlore.dev>
References: <475972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475972/commits/036854b782ff5d8972d742a076e445374a85ceec
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unstable when langchain-core (or adaptors) are released later than tests.

(cherry picked from commit 195ad737bfc1b4a87fc6d93f1c176ec73b2052df)
---
 pkgs/development/python-modules/langchain-tests/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-tests/default.nix b/pkgs/development/python-modules/langchain-tests/default.nix
index 6bb4125fba83..01a7733d746f 100644
--- a/pkgs/development/python-modules/langchain-tests/default.nix
+++ b/pkgs/development/python-modules/langchain-tests/default.nix
@@ -73,6 +73,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # Prone to failure when langchain-core is newer than the tests
+    "test_serdes"
+  ];
+
   passthru = {
     # python updater script sets the wrong tag
     skipBulkUpdate = true;
