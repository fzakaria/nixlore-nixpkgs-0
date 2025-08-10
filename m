From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] kdePackages.kamoso: actually fix
Date: Sun, 10 Aug 2025 10:36:57 +0000
Message-ID: <432489.patch.ff43d515ae22@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/ff43d515ae22302601724f7d329d01f809839557
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kamoso/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/kde/gear/kamoso/default.nix b/pkgs/kde/gear/kamoso/default.nix
index f6d841900521..262fa7eca7f3 100644
--- a/pkgs/kde/gear/kamoso/default.nix
+++ b/pkgs/kde/gear/kamoso/default.nix
@@ -2,6 +2,7 @@
   mkKdeDerivation,
   pkg-config,
   gst_all_1,
+  frei0r,
 }:
 mkKdeDerivation {
   pname = "kamoso";
@@ -10,8 +11,11 @@ mkKdeDerivation {
   extraBuildInputs = [
     gst_all_1.gst-plugins-base
     (gst_all_1.gst-plugins-good.override { qt6Support = true; })
+    gst_all_1.gst-plugins-bad
   ];
 
+  qtWrapperArgs = ["--set FREI0R_PATH ${frei0r}/lib/frei0r-1"];
+
   preFixup = ''
     qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
   '';
