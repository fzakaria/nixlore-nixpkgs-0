From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wmctrl: update src hash
Date: Sun, 14 Sep 2025 07:21:10 +0000
Message-ID: <442828.patch.7825de7365c8@nixpkgs.nixlore.dev>
In-Reply-To: <442828@nixpkgs.nixlore.dev>
References: <442828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442828/commits/7825de7365c86cb354395014fd0c46d63ad1435b
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wmctrl/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wm/wmctrl/package.nix b/pkgs/by-name/wm/wmctrl/package.nix
index 3d115059ffd7..432238cfe21a 100644
--- a/pkgs/by-name/wm/wmctrl/package.nix
+++ b/pkgs/by-name/wm/wmctrl/package.nix
@@ -8,15 +8,13 @@
   libXmu,
 }:
 
-stdenv.mkDerivation rec {
-
+stdenv.mkDerivation (finalAttrs: {
   pname = "wmctrl";
   version = "1.07";
 
   src = fetchurl {
-    # NOTE: 2019-04-11: There is also a semi-official mirror: http://tripie.sweb.cz/utils/wmctrl/
-    url = "https://sites.google.com/site/tstyblo/wmctrl/${pname}-${version}.tar.gz";
-    sha256 = "1afclc57b9017a73mfs9w7lbdvdipmf9q0xdk116f61gnvyix2np";
+    url = "https://web.archive.org/web/20221116231622/http://tripie.sweb.cz/utils/wmctrl/dist/wmctrl-${finalAttrs.version}.tar.gz";
+    hash = "sha256-RW/cIbA0w1UuRNDEvrljAkuKMqpdqf3996oUNSE6kx8=";
   };
 
   strictDeps = true;
@@ -38,5 +36,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.Anton-Latukha ];
     mainProgram = "wmctrl";
   };
-
-}
+})
