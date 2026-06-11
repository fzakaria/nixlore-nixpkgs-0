From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.syslog-rfc5424-formatter: use finalAttrs
Date: Thu, 11 Jun 2026 14:24:33 +0000
Message-ID: <530747.patch.30045e9150a6@nixpkgs.nixlore.dev>
In-Reply-To: <530747@nixpkgs.nixlore.dev>
References: <530747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530747/commits/30045e9150a6b6483098bd52048a727ab77813e8
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/syslog-rfc5424-formatter/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix b/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix
index 1d467b4e55de..c3fc676da5c9 100644
--- a/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix
+++ b/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "syslog-rfc5424-formatter";
   version = "1.2.3";
   format = "setuptools";
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "easypost";
     repo = "syslog-rfc5424-formatter";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-dvRSOMXRmZf0vEEyX6H7OBSfo/PgyOLKuDS8X6g4qe0=";
   };
 
@@ -27,4 +27,4 @@ buildPythonPackage rec {
     license = with lib.licenses; [ isc ];
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
