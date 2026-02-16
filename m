From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] localsend: patch CVE-2026-25154
Date: Mon, 16 Feb 2026 12:12:47 +0000
Message-ID: <491013.patch.a1fd7b611291@nixpkgs.nixlore.dev>
In-Reply-To: <491013@nixpkgs.nixlore.dev>
References: <491013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491013/commits/a1fd7b6112919d879f8123b450997482aeb1fd02
X-GitHub-Login: Goldmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching:
https://github.com/localsend/localsend/security/advisories/GHSA-34v6-52hh-x4r4
Diff:
https://github.com/localsend/localsend/commit/8f3cec85aa29b2b13fed9b2f8e499e1ac9b0504c
(cherry picked from commit ebc5c1b127e53b2dfec1dece09dba92470bb6c34)
---
 pkgs/by-name/lo/localsend/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index 6648bb188a06..f8b254df99f3 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -10,6 +10,7 @@
   libayatana-appindicator,
   undmg,
   makeBinaryWrapper,
+  fetchpatch,
 }:
 
 let
@@ -35,6 +36,18 @@ let
       pasteboard = "sha256-lJA5OWoAHfxORqWMglKzhsL1IFr9YcdAQP/NVOLYB4o=";
     };
 
+    patches = [
+      # Fix for https://github.com/localsend/localsend/security/advisories/GHSA-34v6-52hh-x4r4
+      # See: https://github.com/NixOS/nixpkgs/issues/488755
+      # Can be removed with new release > 1.17.0
+      (fetchpatch {
+        url = "https://github.com/localsend/localsend/commit/8f3cec85aa29b2b13fed9b2f8e499e1ac9b0504c.patch";
+        hash = "sha256-Fswir+TebCDPxHVBg8YM3ROx2uoLG92E3E15wnzHz+U=";
+      })
+    ];
+
+    patchFlags = [ "-p2" ];
+
     postPatch = ''
       substituteInPlace lib/util/native/autostart_helper.dart \
         --replace-fail 'Exec=''${Platform.resolvedExecutable}' "Exec=localsend_app"
