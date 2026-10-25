From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insync: strip .debug files
Date: Sun, 25 Oct 2026 20:56:04 +0000
Message-ID: <578975.patch.354de1a78cd0@nixpkgs.nixlore.dev>
In-Reply-To: <578975@nixpkgs.nixlore.dev>
References: <578975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578975/commits/354de1a78cd06c7158a23b99fe1ac9a401246edb
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/insync/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/insync/package.nix b/pkgs/by-name/in/insync/package.nix
index ac2f109b5a0c..59058375223d 100644
--- a/pkgs/by-name/in/insync/package.nix
+++ b/pkgs/by-name/in/insync/package.nix
@@ -54,6 +54,9 @@ let
       # Remove unused plugins. This is based on missing libraries from the upstream package.
       rm -rf usr/lib/insync/PySide2/Qt/qml/
 
+      # auto-patchelf crashes on *.debug objects
+      find usr -name '*.debug' -type f -delete
+
       mkdir -p $out
       cp -R usr/* $out/
 
@@ -63,7 +66,6 @@ let
     # NB! This did the trick, otherwise it segfaults! However I don't understand why!
     dontStrip = true;
   };
-
 in
 buildFHSEnv {
   inherit pname version;
