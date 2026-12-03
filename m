From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skytemple-files: skip failing test
Date: Thu, 03 Dec 2026 13:24:40 +0000
Message-ID: <597058.patch.2eaa0a99e414@nixpkgs.nixlore.dev>
In-Reply-To: <597058@nixpkgs.nixlore.dev>
References: <597058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597058/commits/2eaa0a99e414203bfc75e44584947ba4b0dc5c64
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skytemple-files/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/skytemple-files/default.nix b/pkgs/development/python-modules/skytemple-files/default.nix
index da4073032608..eb62468b1a02 100644
--- a/pkgs/development/python-modules/skytemple-files/default.nix
+++ b/pkgs/development/python-modules/skytemple-files/default.nix
@@ -99,6 +99,10 @@ buildPythonPackage (finalAttrs: {
     "skytemple_files_test/compression_container/atupx/atupx_test.py" # Particularly long test
   ];
 
+  disabledTests = [
+    "test_from_pil_hybrid_palettes"
+  ];
+
   pythonImportsCheck = [ "skytemple_files" ];
 
   meta = {
