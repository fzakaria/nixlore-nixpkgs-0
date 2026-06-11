From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gp-saml-gui: migrate to pyproject
Date: Thu, 11 Jun 2026 09:12:18 +0000
Message-ID: <530652.patch.8bd541bff318@nixpkgs.nixlore.dev>
In-Reply-To: <530652@nixpkgs.nixlore.dev>
References: <530652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530652/commits/8bd541bff318f7c9d983bda68d1da9d4582ae8f1
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gp-saml-gui/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gp-saml-gui/package.nix b/pkgs/by-name/gp/gp-saml-gui/package.nix
index 7b95b12a45fe..d110c103cdcd 100644
--- a/pkgs/by-name/gp/gp-saml-gui/package.nix
+++ b/pkgs/by-name/gp/gp-saml-gui/package.nix
@@ -12,7 +12,9 @@
 python3Packages.buildPythonPackage (finalAttrs: {
   pname = "gp-saml-gui";
   version = "0.1+20240731-${lib.strings.substring 0 7 finalAttrs.src.rev}";
-  format = "setuptools";
+  pyproject = true;
+
+  build-system = with python3Packages; [ setuptools ];
 
   src = fetchFromGitHub {
     owner = "dlenski";
