From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gp-saml-gui: use finalAttrs
Date: Thu, 11 Jun 2026 09:12:17 +0000
Message-ID: <530652.patch.cfd574bd2a34@nixpkgs.nixlore.dev>
In-Reply-To: <530652@nixpkgs.nixlore.dev>
References: <530652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530652/commits/cfd574bd2a34d8a652829609fb365049fcd1f493
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gp-saml-gui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gp-saml-gui/package.nix b/pkgs/by-name/gp/gp-saml-gui/package.nix
index a33f5e505b14..7b95b12a45fe 100644
--- a/pkgs/by-name/gp/gp-saml-gui/package.nix
+++ b/pkgs/by-name/gp/gp-saml-gui/package.nix
@@ -9,9 +9,9 @@
   gobject-introspection,
   openconnect,
 }:
-python3Packages.buildPythonPackage rec {
+python3Packages.buildPythonPackage (finalAttrs: {
   pname = "gp-saml-gui";
-  version = "0.1+20240731-${lib.strings.substring 0 7 src.rev}";
+  version = "0.1+20240731-${lib.strings.substring 0 7 finalAttrs.src.rev}";
   format = "setuptools";
 
   src = fetchFromGitHub {
@@ -53,4 +53,4 @@ python3Packages.buildPythonPackage rec {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ pallix ];
   };
-}
+})
