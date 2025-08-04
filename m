From: "francisco belliard" <fcodes0@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-manual: ensure kernel-doc.py and split-man.pl are executable for patchShebangs
Date: Mon, 04 Aug 2025 10:20:01 +0000
Message-ID: <430879.patch.5b84c7501029@nixpkgs.nixlore.dev>
In-Reply-To: <430879@nixpkgs.nixlore.dev>
References: <430879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430879/commits/5b84c75010292b4eba584445614014c4f3919646
X-GitHub-Login: fcodes0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-manual/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
index d16ed1c9e82f..d792776f2c92 100644
--- a/pkgs/by-name/li/linux-manual/package.nix
+++ b/pkgs/by-name/li/linux-manual/package.nix
@@ -21,14 +21,17 @@ stdenv.mkDerivation {
   dontBuild = true;
   doInstallCheck = true;
 
-  postPatch = ''
-    # Use scripts/kernel-doc.py here, not scripts/kernel-doc because
-    # patchShebangs skips symlinks
-
-    patchShebangs --build \
-      scripts/kernel-doc.py \
-      scripts/split-man.pl
-  '';
+  postPatch =
+    let
+      scripts = lib.escapeShellArgs [
+        "scripts/kernel-doc.py"
+        "scripts/split-man.pl"
+      ];
+    in
+    ''
+      chmod +x ${scripts}
+      patchShebangs --build ${scripts}
+    '';
 
   installPhase = ''
     runHook preInstall
