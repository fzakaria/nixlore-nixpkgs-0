From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] aml: 0.3.0 -> 1.0.0
Date: Fri, 12 Jun 2026 21:13:31 +0000
Message-ID: <531152.patch.d0bb95c64785@nixpkgs.nixlore.dev>
In-Reply-To: <531152@nixpkgs.nixlore.dev>
References: <531152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531152/commits/d0bb95c6478576344d305e0361952ef090b640d0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/any1/aml/compare/v0.3.0...v1.0.0
(cherry picked from commit 668c37f70926e93e93a9262296b38ab87e662d95)
---
 pkgs/by-name/am/aml/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/am/aml/package.nix b/pkgs/by-name/am/aml/package.nix
index c55e9dc25011..b185ffb70378 100644
--- a/pkgs/by-name/am/aml/package.nix
+++ b/pkgs/by-name/am/aml/package.nix
@@ -3,33 +3,34 @@
   stdenv,
   fetchFromGitHub,
   meson,
-  pkg-config,
   ninja,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aml";
-  version = "0.3.0";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "any1";
     repo = "aml";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-BX+MRqvnwwLPhz22m0gfJ2EkW31KQEi/YTgOCMcQk2Q=";
+    hash = "sha256-10gm6YphZrpLShj3NUj/AG24dSVLZAZbbnXr7GiF4DI=";
   };
 
   nativeBuildInputs = [
     meson
-    pkg-config
     ninja
   ];
 
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
   meta = {
-    description = "Another main loop";
-    inherit (finalAttrs.src.meta) homepage;
+    description = "Andri's Main Loop";
+    homepage = "https://github.com/any1/aml";
     license = lib.licenses.isc;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-    broken = stdenv.hostPlatform.isDarwin;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ nickcao ];
   };
 })
