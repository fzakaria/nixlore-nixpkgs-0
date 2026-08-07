From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.great-tables: turn unused-snapshot error into warning
Date: Fri, 07 Aug 2026 18:09:31 +0000
Message-ID: <550261.patch.2801f03ac6b1@nixpkgs.nixlore.dev>
In-Reply-To: <550261@nixpkgs.nixlore.dev>
References: <550261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550261/commits/2801f03ac6b1318d58dc655baf81e6c8f375c3cf
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/great-tables/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/great-tables/default.nix b/pkgs/development/python-modules/great-tables/default.nix
index 21741589b5f8..9cef0e09d48a 100644
--- a/pkgs/development/python-modules/great-tables/default.nix
+++ b/pkgs/development/python-modules/great-tables/default.nix
@@ -78,6 +78,11 @@ buildPythonPackage (finalAttrs: {
     syrupy
   ];
 
+  pytestFlags = [
+    # unused snapshots trigger an error
+    "--snapshot-warn-unused"
+  ];
+
   disabledTests = [
     # require selenium with chrome driver:
     "test_save_custom_webdriver"
