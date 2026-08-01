From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptomator: 1.19.2 -> 1.19.6
Date: Sat, 01 Aug 2026 17:12:48 +0000
Message-ID: <548135.patch.5cf09cbb22f3@nixpkgs.nixlore.dev>
In-Reply-To: <548135@nixpkgs.nixlore.dev>
References: <548135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548135/commits/5cf09cbb22f339d93e8d2d2262f3e87feeb33bed
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptomator/downgrade-fuse.patch | 13 -------------
 pkgs/by-name/cr/cryptomator/package.nix          | 15 +++++----------
 2 files changed, 5 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/by-name/cr/cryptomator/downgrade-fuse.patch

diff --git a/pkgs/by-name/cr/cryptomator/downgrade-fuse.patch b/pkgs/by-name/cr/cryptomator/downgrade-fuse.patch
deleted file mode 100644
index 8daeee0a30f6..000000000000
--- a/pkgs/by-name/cr/cryptomator/downgrade-fuse.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/pom.xml b/pom.xml
-index fdaf9b328..2dbc69fb8 100644
---- a/pom.xml
-+++ b/pom.xml
-@@ -39,7 +39,7 @@
- 		<cryptomator.integrations.win.version>1.6.0</cryptomator.integrations.win.version>
- 		<cryptomator.integrations.mac.version>1.5.0</cryptomator.integrations.mac.version>
- 		<cryptomator.integrations.linux.version>1.7.0</cryptomator.integrations.linux.version>
--		<cryptomator.fuse.version>6.0.1</cryptomator.fuse.version>
-+		<cryptomator.fuse.version>5.1.0</cryptomator.fuse.version>
- 		<cryptomator.webdav.version>3.0.1</cryptomator.webdav.version>
- 		<cryptomator.webdav-servlet.version>1.2.12</cryptomator.webdav-servlet.version>
- 
diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index 7f3ce7f5b1f4..a280c9d6a1ae 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   fuse3,
   glib,
-  zulu25,
+  zulu27,
   lib,
   libayatana-appindicator,
   makeShellWrapper,
@@ -14,27 +14,22 @@
 }:
 
 let
-  jdk = zulu25.override { enableJavaFX = true; };
+  jdk = zulu27.override { enableJavaFX = true; };
 in
 maven.buildMavenPackage rec {
   pname = "cryptomator";
-  version = "1.19.2";
+  version = "1.19.6";
 
   src = fetchFromGitHub {
     owner = "cryptomator";
     repo = "cryptomator";
     tag = version;
-    hash = "sha256-9JWZaTsL2sfnGQAZI56T2iQnTNhERsFNFFCeLMB7WC0=";
+    hash = "sha256-g9DWxQYyfZ9Tk44jIrbFh0ee4/CXUEFVC+1AZr66QSo=";
   };
 
-  patches = [
-    # fix for "java.lang.IllegalStateException: No fuse library found at expected path"
-    ./downgrade-fuse.patch
-  ];
-
   mvnJdk = jdk;
   mvnParameters = "-Dmaven.test.skip=true -Plinux";
-  mvnHash = "sha256-CXFVs+QWi8ivZaEhJLGywzomcbsV+TviVxVWvvLR5Z4=";
+  mvnHash = "sha256-Q+ZAQnIMcp5RAIhQqJGnFLluoe5B3RZbT4YLIuzqOe8=";
   mvnFetchExtraArgs.env = {
     inherit (env) SOURCE_DATE_EPOCH;
   };
