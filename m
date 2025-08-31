From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lmdb: fix cross compile
Date: Sun, 31 Aug 2025 16:59:25 +0000
Message-ID: <438961.patch.8aeddab81f43@nixpkgs.nixlore.dev>
In-Reply-To: <438961@nixpkgs.nixlore.dev>
References: <438961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438961/commits/8aeddab81f4349606059d8d336fbfa5a25367f34
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lmdb/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lmdb/default.nix b/pkgs/development/python-modules/lmdb/default.nix
index a97f71dad212..5d604682a826 100644
--- a/pkgs/development/python-modules/lmdb/default.nix
+++ b/pkgs/development/python-modules/lmdb/default.nix
@@ -26,16 +26,15 @@ buildPythonPackage rec {
 
   buildInputs = [ lmdb ];
 
+  nativeBuildInputs = [ cffi ];
+
   env.LMDB_FORCE_SYSTEM = 1;
 
   dependencies = [ patch-ng ];
 
   pythonImportsCheck = [ "lmdb" ];
 
-  nativeCheckInputs = [
-    cffi
-    pytestCheckHook
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
     description = "Universal Python binding for the LMDB 'Lightning' Database";
