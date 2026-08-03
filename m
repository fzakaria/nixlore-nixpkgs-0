From: "Ivan Berlin" <me@godmod.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitsi-meet: 1.0.8792 -> 1.0.9367
Date: Mon, 03 Aug 2026 02:56:26 +0000
Message-ID: <548649.patch.18776138facf@nixpkgs.nixlore.dev>
In-Reply-To: <548649@nixpkgs.nixlore.dev>
References: <548649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548649/commits/18776138facf8ee378945287ea077a1753db1901
X-GitHub-Login: g0dm0d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jitsi-meet/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ji/jitsi-meet/package.nix b/pkgs/by-name/ji/jitsi-meet/package.nix
index 50425b233027..c70c64f16350 100644
--- a/pkgs/by-name/ji/jitsi-meet/package.nix
+++ b/pkgs/by-name/ji/jitsi-meet/package.nix
@@ -15,21 +15,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jitsi-meet";
-  version = "1.0.8792";
+  version = "1.0.9367";
 
   src = fetchFromGitHub {
     owner = "jitsi";
     repo = "jitsi-meet";
     tag = lib.last (lib.splitVersion finalAttrs.version);
-    hash = "sha256-K4Xrse1kpNqlUChbQnAjP5lRCRuDfJKiN/022tCmMVQ=";
+    hash = "sha256-ohajOdZ4VKpX9PW9VUriqBgmUv0LnpinhAhZXi3TjFk=";
   };
 
   env = {
     makeFlags = "source-package";
     makeCacheWritable = true;
+    forceGitDeps = true;
     npmDeps = fetchNpmDeps {
       inherit (finalAttrs) src;
-      hash = "sha256-2NPfr3gskHz9zSGs//uzyCCuE+CZ295hhitDPlS9xuY=";
+      hash = "sha256-5fGaX8VFCCMkTeQuhFPwd9W7cBNVML/bVYLODq07s5w=";
+      forceGitDeps = true;
     };
   };
 
