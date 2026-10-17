From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] qlcplus: add versionCheckHook
Date: Sat, 17 Oct 2026 08:31:13 +0000
Message-ID: <575180.patch.d21cc02fe1eb@nixpkgs.nixlore.dev>
In-Reply-To: <575180@nixpkgs.nixlore.dev>
References: <575180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575180/commits/d21cc02fe1eb77cf5c78aa774b320f1af09a79bc
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlcplus/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ql/qlcplus/package.nix b/pkgs/by-name/ql/qlcplus/package.nix
index 4998ca0d8a63..d07c2895202c 100644
--- a/pkgs/by-name/ql/qlcplus/package.nix
+++ b/pkgs/by-name/ql/qlcplus/package.nix
@@ -15,6 +15,7 @@
   libsndfile,
   fftw,
   libgpiod,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -92,6 +93,12 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  # The QApplication needs a platform even to print --version
+  preVersionCheck = ''
+    export QT_QPA_PLATFORM=offscreen
+  '';
+  versionCheckKeepEnvironment = [ "QT_QPA_PLATFORM" ];
 
   passthru.updateScript = nix-update-script {
     # Tags look like QLC+_5.3.0
