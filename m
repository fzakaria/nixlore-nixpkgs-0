From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.peakrdl-cheader: use finalAttrs style
Date: Tue, 07 Apr 2026 05:08:57 +0000
Message-ID: <507485.patch.8de507677bc1@nixpkgs.nixlore.dev>
In-Reply-To: <507485@nixpkgs.nixlore.dev>
References: <507485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507485/commits/8de507677bc1ce8b883af5907a93aa89b292540e
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peakrdl-cheader/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/peakrdl-cheader/default.nix b/pkgs/development/python-modules/peakrdl-cheader/default.nix
index f3c6287ee576..3e9664896639 100644
--- a/pkgs/development/python-modules/peakrdl-cheader/default.nix
+++ b/pkgs/development/python-modules/peakrdl-cheader/default.nix
@@ -10,7 +10,7 @@
   systemrdl-compiler,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "peakrdl-cheader";
   version = "1.0.0";
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "SystemRDL";
     repo = "PeakRDL-cheader";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-1LxKGCea5ClKmrArl+CM6ZRpiTh2ThbYSe9TYYHjRlY=";
   };
 
@@ -42,4 +42,4 @@ buildPythonPackage rec {
     license = lib.licenses.lgpl3;
     maintainers = [ lib.maintainers.jmbaur ];
   };
-}
+})
