From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] w3m: add NixOS test to passthru
Date: Mon, 30 Nov 2026 09:59:30 +0000
Message-ID: <595488.patch.f526f941c714@nixpkgs.nixlore.dev>
In-Reply-To: <595488@nixpkgs.nixlore.dev>
References: <595488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595488/commits/f526f941c71422755eda214477996038510e265e
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/w3/w3m/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index 84c2282e5db9..2629e7d1eac4 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -19,6 +19,7 @@
   pkg-config,
   buildPackages,
   w3m,
+  nixosTests,
   testers,
   updateAutotoolsGnuConfigScriptsHook,
 }:
@@ -129,10 +130,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = false;
 
-  passthru.tests.version = testers.testVersion {
-    inherit (finalAttrs) version;
-    package = w3m;
-    command = "w3m -version";
+  passthru.tests = {
+    inherit (nixosTests) w3m;
+
+    version = testers.testVersion {
+      inherit (finalAttrs) version;
+      package = w3m;
+      command = "w3m -version";
+    };
   };
 
   __structuredAttrs = true;
