From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/39] interstellar: make extraWrapProgramArgs a list
Date: Sun, 13 Sep 2026 16:10:36 +0000
Message-ID: <562933.patch.a5e9947cb53b@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/a5e9947cb53b58080f0401a7d7e61d25feb95b6a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/interstellar/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
index d1ceeada317a..cef4270b6785 100644
--- a/pkgs/by-name/in/interstellar/package.nix
+++ b/pkgs/by-name/in/interstellar/package.nix
@@ -71,9 +71,12 @@ flutter341.buildFlutterApplication (finalAttrs: {
     install -D --mode=0644 linux/appimage/interstellar.desktop --target-directory $out/share/applications
   '';
 
-  extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : $out/app/${finalAttrs.pname}/lib
-  '';
+  extraWrapProgramArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "$out/app/${finalAttrs.pname}/lib"
+  ];
 
   passthru = {
     pubspecSource =
