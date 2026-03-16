From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] python3Packages.swh-export: switch to `finalAttrs` pattern
Date: Mon, 16 Mar 2026 07:08:22 +0000
Message-ID: <500321.patch.ed297c07eb64@nixpkgs.nixlore.dev>
In-Reply-To: <500321@nixpkgs.nixlore.dev>
References: <500321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500321/commits/ed297c07eb64b88d5c13cf601de8f84af266b5b0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-export/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/swh-export/default.nix b/pkgs/development/python-modules/swh-export/default.nix
index bdb3b5cd7673..f266fd2acda6 100644
--- a/pkgs/development/python-modules/swh-export/default.nix
+++ b/pkgs/development/python-modules/swh-export/default.nix
@@ -22,7 +22,7 @@
   pkgs,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "swh-export";
   version = "1.8.0";
   pyproject = true;
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     group = "swh";
     owner = "devel";
     repo = "swh-export";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-n97MMYn7EmTrv411YSxUD1+zfbFB8KOSns44N3NqqV8=";
   };
 
@@ -87,4 +87,4 @@ buildPythonPackage rec {
     license = lib.licenses.gpl3Only;
     maintainers = [ ];
   };
-}
+})
