From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zvbi: enable doCheck
Date: Mon, 15 Sep 2025 16:41:35 +0000
Message-ID: <443205.patch.576488560054@nixpkgs.nixlore.dev>
In-Reply-To: <443205@nixpkgs.nixlore.dev>
References: <443205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443205/commits/576488560054918a96dadbad7c0fbc65f615b0e0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zv/zvbi/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/zv/zvbi/package.nix b/pkgs/by-name/zv/zvbi/package.nix
index 60a80c9269b7..6652fb1b4f0b 100644
--- a/pkgs/by-name/zv/zvbi/package.nix
+++ b/pkgs/by-name/zv/zvbi/package.nix
@@ -7,6 +7,7 @@
   libintl,
   stdenv,
   testers,
+  tzdata,
   validatePkgConfig,
 }:
 
@@ -36,6 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     libintl
   ];
 
+  nativeCheckInputs = [
+    tzdata
+  ];
+
   outputs = [
     "out"
     "dev"
@@ -44,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform && !stdenv.hostPlatform.isDarwin;
+
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     updateScript = gitUpdater { rev-prefix = "v"; };
