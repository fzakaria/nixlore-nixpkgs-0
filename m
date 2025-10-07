From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.coqutil: 0.0.6 -> 0.0.7
Date: Tue, 07 Oct 2025 13:02:29 +0000
Message-ID: <449500.patch.2a77d405ce81@nixpkgs.nixlore.dev>
In-Reply-To: <449500@nixpkgs.nixlore.dev>
References: <449500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449500/commits/2a77d405ce81ae36e67632080f0cf07a24bf692f
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/coqutil/default.nix           | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/coq-modules/coqutil/default.nix b/pkgs/development/coq-modules/coqutil/default.nix
index 53aff2a614db..67655165ae14 100644
--- a/pkgs/development/coq-modules/coqutil/default.nix
+++ b/pkgs/development/coq-modules/coqutil/default.nix
@@ -1,12 +1,13 @@
 {
-  coq,
-  findutils,
   lib,
   mkCoqDerivation,
+  coq,
+  stdlib,
+  findutils,
   version ? null,
 }:
 
-mkCoqDerivation {
+(mkCoqDerivation {
   pname = "coqutil";
   owner = "mit-plv";
 
@@ -14,6 +15,10 @@ mkCoqDerivation {
   defaultVersion =
     with lib.versions;
     lib.switch coq.version [
+      {
+        case = isGe "9.0";
+        out = "0.0.7";
+      }
       {
         case = range "8.18" "8.20";
         out = "0.0.6";
@@ -25,14 +30,24 @@ mkCoqDerivation {
     ] null;
 
   releaseRev = v: "v${v}";
+  release."0.0.7".sha256 = "sha256-A5QDQscZ9BUxxcGTI2RDYOKTZoCYexJQuGNl9i+Wt/g=";
   release."0.0.6".sha256 = "sha256-c/ddrj0ahuaj9Zu7YBqK7Q0ur+LK7Fgaa//nxQpQcm4=";
   release."0.0.5".sha256 = "sha256-vkZIAAr82GNuCGlCVRgSCj/nqIdD8FITBiX1a8fybqw=";
 
   nativeBuildInputs = [ findutils ];
 
+  propagatedBuildInputs = [ ];
+
   meta = {
     description = "Coq library for tactics, basic definitions, sets, maps";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ stepbrobd ];
   };
-}
+}).overrideAttrs
+  (
+    o:
+    lib.optionalAttrs (o.version != null && o.version != "dev" && lib.versionAtLeast o.version "0.0.7")
+      {
+        propagatedBuildInputs = o.propagatedBuildInputs ++ [ stdlib ];
+      }
+  )
