From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vikunja-desktop: fix desktop file
Date: Sat, 05 Sep 2026 00:23:17 +0000
Message-ID: <560054.patch.fd2b9640f64f@nixpkgs.nixlore.dev>
In-Reply-To: <560054@nixpkgs.nixlore.dev>
References: <560054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560054/commits/fd2b9640f64f8038547bd9f7b2ba5dda55f404d9
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing URL scheme handler to supported mime types and add %U field
code to program arguments. This is required to support OIDC login via
the browser, which uses a vikunja-desktop:// callback URL.
---
 pkgs/by-name/vi/vikunja-desktop/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
index 446f3a503aa9..7f65d32d4053 100644
--- a/pkgs/by-name/vi/vikunja-desktop/package.nix
+++ b/pkgs/by-name/vi/vikunja-desktop/package.nix
@@ -125,12 +125,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
-  # The desktop item properties should be kept in sync with data from upstream:
   desktopItems = [
     (makeDesktopItem {
       name = "vikunja-desktop";
-      exec = executableName;
-      icon = "vikunja";
+      exec = "${executableName} %U";
+      icon = "vikunja-desktop";
+      terminal = false;
       desktopName = "Vikunja Desktop";
       genericName = "To-Do list app";
       comment = finalAttrs.meta.description;
@@ -138,6 +138,9 @@ stdenv.mkDerivation (finalAttrs: {
         "ProjectManagement"
         "Office"
       ];
+      mimeTypes = [
+        "x-scheme-handler/vikunja-desktop"
+      ];
     })
   ];
 
