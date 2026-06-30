From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tlp: 1.9.1 -> 1.10.2
Date: Tue, 30 Jun 2026 15:29:55 +0000
Message-ID: <537098.patch.cab0078c256d@nixpkgs.nixlore.dev>
In-Reply-To: <537098@nixpkgs.nixlore.dev>
References: <537098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537098/commits/cab0078c256d1bf79d15881c157036d177573fc2
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tlp-pd:
Remove dbus-python from dependencies. See commit [0] b2b5f74a69.

[0]: https://github.com/linrunner/TLP/commit/b2b5f74a69
---
 pkgs/by-name/tl/tlp-pd/package.nix | 1 -
 pkgs/tools/misc/tlp/default.nix    | 4 ++--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tl/tlp-pd/package.nix b/pkgs/by-name/tl/tlp-pd/package.nix
index c24d878bd11d..70ce050802d8 100644
--- a/pkgs/by-name/tl/tlp-pd/package.nix
+++ b/pkgs/by-name/tl/tlp-pd/package.nix
@@ -18,7 +18,6 @@ python3Packages.buildPythonApplication {
 
   dependencies = with python3Packages; [
     pygobject3
-    dbus-python
   ];
 
   makeFlags = [ "DESTDIR=${placeholder "out"}" ];
diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
index c85c5ba129f6..c66fa0e1de67 100644
--- a/pkgs/tools/misc/tlp/default.nix
+++ b/pkgs/tools/misc/tlp/default.nix
@@ -30,13 +30,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "tlp";
-  version = "1.9.1";
+  version = "1.10.2";
 
   src = fetchFromGitHub {
     owner = "linrunner";
     repo = "TLP";
     rev = version;
-    hash = "sha256-23B+KV0VrvfSneKIFB9sm9iZZm8uZRk+r60W13++J4g=";
+    hash = "sha256-/xTg53eJ+AKrlG++nQGLsosaWzg1JrwGIGB2+h0MZDI=";
   };
 
   # XXX: See patch files for relevant explanations.
