From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] ttf2pt1: make use of lib.licenses
Date: Sat, 04 Oct 2025 14:58:30 +0000
Message-ID: <448555.patch.d1fd12866891@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/d1fd12866891a7813aa3787398aa4f6deef9386f
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttf2pt1/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tt/ttf2pt1/package.nix b/pkgs/by-name/tt/ttf2pt1/package.nix
index 67f27ccb9bd3..c04bd07949c1 100644
--- a/pkgs/by-name/tt/ttf2pt1/package.nix
+++ b/pkgs/by-name/tt/ttf2pt1/package.nix
@@ -47,7 +47,13 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "True Type to Postscript Type 3 converter, fpdf";
     homepage = "https://ttf2pt1.sourceforge.net/index.html";
-    license = "ttf2pt1";
+    license = with lib.licenses; [
+      gpl2Plus
+      {
+        fullName = "ttf2pt1 License";
+        url = "https://git.altlinux.org/gears/t/ttf2pt1.git?p=ttf2pt1.git;a=blob;f=ttf2pt1/COPYRIGHT;h=75e8f38e5a7638ee7d23892c86442ddcc35f4761;hb=f3cdb9f16159edf8115dc81520be9af791e846b2";
+      }
+    ];
     platforms = lib.platforms.linux;
   };
 })
