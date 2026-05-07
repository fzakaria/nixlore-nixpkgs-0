From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netmask: 2.4.4 -> 2.5.0
Date: Thu, 07 May 2026 14:14:27 +0000
Message-ID: <517697.patch.aaba346b893c@nixpkgs.nixlore.dev>
In-Reply-To: <517697@nixpkgs.nixlore.dev>
References: <517697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517697/commits/aaba346b893c1db69c260e3d2f168aa22185fa23
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netmask/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netmask/package.nix b/pkgs/by-name/ne/netmask/package.nix
index 59847d82c024..0a4101087271 100644
--- a/pkgs/by-name/ne/netmask/package.nix
+++ b/pkgs/by-name/ne/netmask/package.nix
@@ -3,22 +3,33 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  autoconf-archive,
+  pkg-config,
   texinfo,
+  check,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "netmask";
-  version = "2.4.4";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "tlby";
     repo = "netmask";
     rev = "v${finalAttrs.version}";
-    sha256 = "1269bmdvl534wr0bamd7cqbnr76pnb14yn8ly4qsfg29kh7hrds6";
+    hash = "sha256-BXCZsk+52nygxtY1s4C79WCwy/iOSwgRnQYnauWGipQ=";
   };
 
   buildInputs = [ texinfo ];
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
+    pkg-config
+  ];
+
+  nativeCheckInputs = [ check ];
+
+  doCheck = true;
 
   meta = {
     homepage = "https://github.com/tlby/netmask";
