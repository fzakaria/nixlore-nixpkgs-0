From: "anubis" <BK_anubis_GG@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbfc-linux: 0.3.19 -> 0.5.2
Date: Fri, 19 Jun 2026 22:22:37 +0000
Message-ID: <533449.patch.e9f75bfda0be@nixpkgs.nixlore.dev>
In-Reply-To: <533449@nixpkgs.nixlore.dev>
References: <533449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533449/commits/e9f75bfda0beb1a4d310712049cf5f4711a61d72
X-GitHub-Login: bohanubis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbfc-linux/package.nix | 36 ++++++++++++++++++++------
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/nb/nbfc-linux/package.nix b/pkgs/by-name/nb/nbfc-linux/package.nix
index eaca2a5ef4c0..171b7f779708 100644
--- a/pkgs/by-name/nb/nbfc-linux/package.nix
+++ b/pkgs/by-name/nb/nbfc-linux/package.nix
@@ -3,38 +3,58 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  pkg-config,
+  lua5_4,
   curl,
+  libxml2,
+  openssl,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nbfc-linux";
-  version = "0.3.19";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "nbfc-linux";
     repo = "nbfc-linux";
     tag = finalAttrs.version;
-    hash = "sha256-ARUhm1K3A0bzVRen6VO3KvomkPl1S7vx2+tmg2ZtL8s=";
+    hash = "sha256-468/dFRjEgyJ0AW98wKq04WKZ4sZyzswBASSF6hyjVY=";
   };
 
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
 
-  buildInputs = [ curl ];
+  buildInputs = [
+    lua5_4
+    curl
+    libxml2
+    openssl
+  ];
 
   configureFlags = [
-    "--prefix=${placeholder "out"}"
-    "--sysconfdir=${placeholder "out"}/etc"
     "--bindir=${placeholder "out"}/bin"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "C port of Stefan Hirschmann's NoteBook FanControl";
     longDescription = ''
       nbfc-linux provides fan control service for notebooks
     '';
     homepage = "https://github.com/nbfc-linux/nbfc-linux";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.Celibistrial ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      Celibistrial
+      bohanubis
+    ];
     mainProgram = "nbfc";
     platforms = lib.platforms.linux;
   };
