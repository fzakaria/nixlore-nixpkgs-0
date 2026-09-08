From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inav-blackbox-tools: unstable-2021-04-22 -> 9.0.0
Date: Tue, 08 Sep 2026 01:17:16 +0000
Message-ID: <561114.patch.825d6b38a90c@nixpkgs.nixlore.dev>
In-Reply-To: <561114@nixpkgs.nixlore.dev>
References: <561114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561114/commits/825d6b38a90c4b86ffa9e50054bcf95e8e30bebd
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/inav-blackbox-tools/package.nix        | 26 ++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/in/inav-blackbox-tools/package.nix b/pkgs/by-name/in/inav-blackbox-tools/package.nix
index 78baf551a5cd..30ddeacba150 100644
--- a/pkgs/by-name/in/inav-blackbox-tools/package.nix
+++ b/pkgs/by-name/in/inav-blackbox-tools/package.nix
@@ -6,18 +6,32 @@
   cairo,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "inav-blackbox-tools";
-  version = "unstable-2021-04-22";
+  version = "9.0.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "iNavFlight";
     repo = "blackbox-tools";
-    rev = "0109e2fb9b44d593e60bca4cef4098d83c55c373";
-    sha256 = "1rdlw74dqq0hahnka2w2pgvs172vway2x6v8byxl2s773l22k4ln";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DAHSYK/r4Cwgg1X/4HofDu1Z0+xxGHgWFtUcjMqhV5g=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail '$(shell git diff --shortstat)' '1'
+  '';
+
+  makeFlags = [
+    "BLACKBOX_COMMIT=1918a75"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
 
   buildInputs = [ cairo ];
 
@@ -38,4 +52,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.all;
     broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/inav-blackbox-tools.x86_64-darwin
   };
-}
+})
