From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/48] python3Packages.shiboken6: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:40 +0000
Message-ID: <573073.patch.85c64875fe72@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/85c64875fe72f79943e907c29802d103d5250b1e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiboken6/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
index b5b9a8e98ac1..6d8af6649cd6 100644
--- a/pkgs/development/python-modules/shiboken6/default.nix
+++ b/pkgs/development/python-modules/shiboken6/default.nix
@@ -22,7 +22,7 @@ stdenv'.mkDerivation (finalAttrs: {
     cmake
     python.pkgs.ninja
     shiboken6-generator
-    (python.pythonOnBuildForHost.withPackages (ps: [
+    (python.withPackages (ps: [
       ps.packaging
       ps.setuptools
     ]))
