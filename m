From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_textidote_0.8.3_=E2=86=92_0.9?=
Date: Sun, 17 May 2026 22:41:23 +0000
Message-ID: <518522.c4472734798@nixpkgs.nixlore.dev>
In-Reply-To: <518522@nixpkgs.nixlore.dev>
References: <518522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518522#issuecomment-4472734798
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got it building locally, just waiting to hear back from upstream since they haven't tagged it properly.

```patch
diff --git a/pkgs/by-name/te/textidote/package.nix b/pkgs/by-name/te/textidote/package.nix
index 6ad359dd4e..966b3dc7ba 100644
--- a/pkgs/by-name/te/textidote/package.nix
+++ b/pkgs/by-name/te/textidote/package.nix
@@ -11,7 +11,7 @@
 
 let
   pname = "textidote";
-  version = "0.8.3";
+  version = "0.9";
   # We can't compile with > Java 11 yet because that's the last version that supports targeting Java 6
   jdk = jdk11;
 
@@ -25,8 +25,8 @@
     src = fetchFromGitHub {
       owner = "sylvainhalle";
       repo = "textidote";
-      tag = "v${version}";
-      hash = "sha256-QMSoxk5jDn6qsdxffXJ/S4eTIzLjJdAEbdaK8MZIavI=";
+      rev = "304c1df20df9a6c4328a62d96ef432bd5c9cc916";
+      hash = "sha256-VgXHM9Ts8aD0EzP+KszIKDCgG2zo4atEuKjcVx0KqUY=";
     };
 
     nativeBuildInputs = [
@@ -54,7 +54,7 @@
 
     dontFixup = true;
     outputHashMode = "recursive";
-    outputHash = "sha256-LrFClt8zN/ma42+Yoqwoy03TCuC3JfAeb02vehkljBo=";
+    outputHash = "sha256-dWb9jI2gCK5DpiN7jkyZ4XtaoMDExqDbvCt1lpYOCp0=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -97,10 +97,10 @@
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 textidote.jar $out/share/textidote/textidote.jar
+    install -Dm644 textidote-${version}.jar $out/share/textidote/textidote-${version}.jar
 
     makeWrapper ${lib.getExe jdk} $out/bin/textidote \
-      --add-flags "-jar $out/share/textidote/textidote.jar --name textidote"
+      --add-flags "-jar $out/share/textidote/textidote-${version}.jar --name textidote"
 
     runHook postInstall
   '';
```
