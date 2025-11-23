From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] balena-cli: move versionCheckHook to nativeInstallCheckInputs
Date: Sun, 23 Nov 2025 06:54:05 +0000
Message-ID: <464188.patch.af61ac4b0ce0@nixpkgs.nixlore.dev>
In-Reply-To: <464188@nixpkgs.nixlore.dev>
References: <464188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464188/commits/af61ac4b0ce06161df34bb504eea22ed27a4605b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balena-cli/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index da3b64c558f3..666b8c5f5f81 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -37,7 +37,6 @@ buildNpmPackage' rec {
   nativeBuildInputs = [
     node-gyp'
     python3
-    versionCheckHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     cctools
@@ -47,6 +46,9 @@ buildNpmPackage' rec {
     udev
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
   doInstallCheck = true;
   versionCheckProgram = "${placeholder "out"}/bin/balena";
 
