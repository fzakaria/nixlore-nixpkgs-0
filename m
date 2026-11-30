From: "ark" <adrian@forn.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] railway: 5.30.4 -> 5.77.1
Date: Mon, 30 Nov 2026 18:43:54 +0000
Message-ID: <595708.patch.3d4f59fae50c@nixpkgs.nixlore.dev>
In-Reply-To: <595708@nixpkgs.nixlore.dev>
References: <595708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595708/commits/3d4f59fae50c6410295feffd11c0d6b8fddbc828
X-GitHub-Login: bhark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/railway/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/railway/package.nix b/pkgs/by-name/ra/railway/package.nix
index 15936510d469..b3a133b6b5fb 100644
--- a/pkgs/by-name/ra/railway/package.nix
+++ b/pkgs/by-name/ra/railway/package.nix
@@ -5,29 +5,40 @@
   pkg-config,
   makeBinaryWrapper,
   openssl,
+  sqlite,
+  versionCheckHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "railway";
-  version = "5.30.4";
+  version = "5.77.1";
 
   src = fetchFromGitHub {
     owner = "railwayapp";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Onw4/jxKWHPLSxdvHUHzMpxCUT5B8rdIHljrMOPEqeA=";
+    hash = "sha256-U2IXTT8ckQHM5ObOqugLwP80eZ0ba0BlH5t/uTNjVes=";
   };
 
-  cargoHash = "sha256-LE4wt0ymwsNlQ8ywDoml11+okXeyB5iNb2pg12mTGwE=";
+  cargoHash = "sha256-Rs5IFVFUG1s6eJaqh4CliWSTxgHkQQKDJxkP87m5MdE=";
 
   nativeBuildInputs = [
     pkg-config
     makeBinaryWrapper
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    sqlite
+  ];
 
   env.OPENSSL_NO_VENDOR = 1;
 
+  # upstream tests need network and host tools (/usr/bin, python3, node)
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   postInstall = ''
     wrapProgram $out/bin/railway \
       --set RAILWAY_NO_AUTO_UPDATE true
