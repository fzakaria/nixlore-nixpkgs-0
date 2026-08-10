From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/36] tclPackages.yajl-tcl: use finalAttrs
Date: Mon, 10 Aug 2026 13:22:40 +0000
Message-ID: <551143.patch.e8214e523088@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/e8214e523088b9070e6cae5e3cd0f10964d3f414
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/ya/yajl-tcl/package.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix b/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix
index 9b5f71c9cc97..742d28cfbd87 100644
--- a/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix
@@ -7,14 +7,14 @@
   yajl,
 }:
 
-mkTclDerivation rec {
+mkTclDerivation (finalAttrs: {
   pname = "yajl-tcl";
   version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "flightaware";
     repo = "yajl-tcl";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-MKm/cfZxPoxpsHuZf9qSXZXzdFbDb7IGeJgMHGh9bcE=";
   };
 
@@ -37,8 +37,8 @@ mkTclDerivation rec {
   meta = {
     description = "Tcl bindings for Yet Another JSON Library";
     homepage = "https://github.com/flightaware/yajl-tcl";
-    changelog = "https://github.com/flightaware/yajl-tcl/blob/${src.tag}/ChangeLog";
+    changelog = "https://github.com/flightaware/yajl-tcl/blob/${finalAttrs.src.tag}/ChangeLog";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fgaz ];
   };
-}
+})
