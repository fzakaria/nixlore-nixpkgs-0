From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cups-pdf: fix settings type
Date: Sat, 30 Aug 2025 13:16:38 +0000
Message-ID: <438619.patch.36b01f623e96@nixpkgs.nixlore.dev>
In-Reply-To: <438619@nixpkgs.nixlore.dev>
References: <438619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438619/commits/36b01f623e962c9da88d8fa2de9db3df61541701
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/printing/cups-pdf.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/printing/cups-pdf.nix b/nixos/modules/services/printing/cups-pdf.nix
index ccb5f4963e9c..25c5fb8a89b1 100644
--- a/nixos/modules/services/printing/cups-pdf.nix
+++ b/nixos/modules/services/printing/cups-pdf.nix
@@ -42,12 +42,14 @@ let
   instanceSettings = name: {
     freeformType =
       with lib.types;
-      nullOr (oneOf [
-        int
-        str
-        path
-        package
-      ]);
+      attrsOf (
+        nullOr (oneOf [
+          int
+          str
+          path
+          package
+        ])
+      );
     # override defaults:
     # inject instance name into paths,
     # also avoid conflicts between user names and special dirs
