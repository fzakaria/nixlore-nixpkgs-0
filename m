From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kdePackages.kaccounts-providers: make google client id and scopes configurable
Date: Wed, 06 May 2026 15:50:22 +0000
Message-ID: <517355.patch.d51e49725392@nixpkgs.nixlore.dev>
In-Reply-To: <517355@nixpkgs.nixlore.dev>
References: <517355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517355/commits/d51e49725392f52f0d2c940b21678bb00f0f4542
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kaccounts-providers/default.nix | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/kde/gear/kaccounts-providers/default.nix b/pkgs/kde/gear/kaccounts-providers/default.nix
index bf0ecf678302..5a6f7e663721 100644
--- a/pkgs/kde/gear/kaccounts-providers/default.nix
+++ b/pkgs/kde/gear/kaccounts-providers/default.nix
@@ -1,9 +1,20 @@
 {
+  lib,
   mkKdeDerivation,
   intltool,
   qtdeclarative,
   qtwebengine,
+  googleClientId ? null,
+  googleClientSecret ? null,
+  withGoogleDriveScope ? false,
+  withYoutubeScope ? true,
 }:
+let
+  scopes =
+    lib.optional withYoutubeScope "'https://www.googleapis.com/auth/youtube.upload'"
+    ++ lib.optional withGoogleDriveScope "'https://www.googleapis.com/auth/drive'";
+  scopeLine = lib.concatStringsSep ",\n              " scopes;
+in
 mkKdeDerivation {
   pname = "kaccounts-providers";
 
@@ -12,4 +23,19 @@ mkKdeDerivation {
     qtdeclarative
     qtwebengine
   ];
+
+  postPatch =
+    lib.optionalString (googleClientId != null) ''
+      sed -i 's|<setting name="ClientId">[^<]*</setting>|<setting name="ClientId">${googleClientId}</setting>|' \
+        providers/google.provider.in
+    ''
+    + lib.optionalString (googleClientSecret != null) ''
+      sed -i 's|<setting name="ClientSecret">[^<]*</setting>|<setting name="ClientSecret">${googleClientSecret}</setting>|' \
+        providers/google.provider.in
+    ''
+    + ''
+      substituteInPlace providers/google.provider.in \
+        --replace-fail "'https://www.googleapis.com/auth/youtube.upload'" \
+                       ${lib.escapeShellArg scopeLine}
+    '';
 }
