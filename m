From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythpn3Packages.sshfs: migrate to finalAttrs
Date: Sun, 29 Nov 2026 10:45:34 +0000
Message-ID: <594975.patch.d3a5d3ce4fac@nixpkgs.nixlore.dev>
In-Reply-To: <594975@nixpkgs.nixlore.dev>
References: <594975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594975/commits/d3a5d3ce4fac8379f75ad13424e198baa52d40e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sshfs/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sshfs/default.nix b/pkgs/development/python-modules/sshfs/default.nix
index 819e843a73f4..52c5557a078f 100644
--- a/pkgs/development/python-modules/sshfs/default.nix
+++ b/pkgs/development/python-modules/sshfs/default.nix
@@ -14,7 +14,7 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "sshfs";
   version = "2026.11.0";
   pyproject = true;
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "fsspec";
     repo = "sshfs";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-nefQnDCfIExbb6nhgqj+StuxNXnMWzgT5H6yxRx5Vos=";
   };
 
@@ -68,7 +68,8 @@ buildPythonPackage rec {
   meta = {
     description = "SSH/SFTP implementation for fsspec";
     homepage = "https://github.com/fsspec/sshfs/";
-    changelog = "https://github.com/fsspec/sshfs/releases/tag/${src.tag}";
+    changelog = "https://github.com/fsspec/sshfs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
+    maintainers = [ ];
   };
-}
+})
