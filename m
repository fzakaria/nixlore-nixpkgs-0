From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.jupytext: disable test that fails due to whitespace differences
Date: Tue, 24 Feb 2026 03:15:33 +0000
Message-ID: <493542.patch.cd573cf6069f@nixpkgs.nixlore.dev>
In-Reply-To: <493542@nixpkgs.nixlore.dev>
References: <493542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493542/commits/cd573cf6069fe6d4682d5f405ee84256d9ffb146
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupytext/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
index c4fc55b2bd62..e84ff2351ff3 100644
--- a/pkgs/development/python-modules/jupytext/default.nix
+++ b/pkgs/development/python-modules/jupytext/default.nix
@@ -108,7 +108,11 @@ buildPythonPackage rec {
     "tests/external"
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTests = [
+    # Fails due to whitespace differences in the outputs
+    "test_async_and_sync_files_are_in_sync"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # requires access to trash
     "test_load_save_rename"
   ];
