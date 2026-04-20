From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mattermost: fix override for mattermostLatest
Date: Mon, 20 Apr 2026 00:38:50 +0000
Message-ID: <511608.patch.757dcf0a7700@nixpkgs.nixlore.dev>
In-Reply-To: <511608@nixpkgs.nixlore.dev>
References: <511608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511608/commits/757dcf0a770031e765b3266a2183baf53c6b28b0
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 24773d4f5542e8600df67ca47eec1e354895685d)
---
 pkgs/by-name/ma/mattermost/package.nix       |  1 +
 pkgs/by-name/ma/mattermostLatest/package.nix | 44 +++++++++++---------
 2 files changed, 25 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
index c00166dab278..2b77f7c1515e 100644
--- a/pkgs/by-name/ma/mattermost/package.nix
+++ b/pkgs/by-name/ma/mattermost/package.nix
@@ -27,6 +27,7 @@
       unlock(.; "@floating-ui/react"; "channels/node_modules/@floating-ui/react")
     '';
   },
+  ...
 }:
 
 let
diff --git a/pkgs/by-name/ma/mattermostLatest/package.nix b/pkgs/by-name/ma/mattermostLatest/package.nix
index 33facbda2518..138b7df0cfdf 100644
--- a/pkgs/by-name/ma/mattermostLatest/package.nix
+++ b/pkgs/by-name/ma/mattermostLatest/package.nix
@@ -1,23 +1,27 @@
 {
   mattermost,
-}:
+  ...
+}@args:
 
-mattermost.override {
-  versionInfo = {
-    # Latest, non-RC releases only.
-    # If the latest is an ESR (Extended Support Release),
-    # duplicate it here to facilitate the update script.
-    # See https://docs.mattermost.com/about/mattermost-server-releases.html
-    # and make sure the version regex is up to date here.
-    # Ensure you also check ../mattermost/package.nix for ESR releases.
-    regex = "^v(11\\.[0-9]+\\.[0-9]+)$";
-    version = "11.5.1";
-    srcHash = "sha256-3ij6JYGectkAYc2z6caD3L0NUP1UJJ6QaR2qLcTWXoI=";
-    vendorHash = "sha256-ao8jWfrzMTs9JJokaGH0kuoZ0d3VnIDGc5uDN2hCrhk=";
-    npmDepsHash = "sha256-r7iq1pCAJjFyspZBdeNWe00W7A3l73PGC6rrsZ7O6Uw=";
-    lockfileOverlay = ''
-      unlock(.; "@floating-ui/react"; "channels/node_modules/@floating-ui/react")
-    '';
-    autoUpdate = ./package.nix;
-  };
-}
+mattermost.override (
+  {
+    versionInfo = {
+      # Latest, non-RC releases only.
+      # If the latest is an ESR (Extended Support Release),
+      # duplicate it here to facilitate the update script.
+      # See https://docs.mattermost.com/about/mattermost-server-releases.html
+      # and make sure the version regex is up to date here.
+      # Ensure you also check ../mattermost/package.nix for ESR releases.
+      regex = "^v(11\\.[0-9]+\\.[0-9]+)$";
+      version = "11.5.1";
+      srcHash = "sha256-3ij6JYGectkAYc2z6caD3L0NUP1UJJ6QaR2qLcTWXoI=";
+      vendorHash = "sha256-ao8jWfrzMTs9JJokaGH0kuoZ0d3VnIDGc5uDN2hCrhk=";
+      npmDepsHash = "sha256-r7iq1pCAJjFyspZBdeNWe00W7A3l73PGC6rrsZ7O6Uw=";
+      lockfileOverlay = ''
+        unlock(.; "@floating-ui/react"; "channels/node_modules/@floating-ui/react")
+      '';
+      autoUpdate = ./package.nix;
+    };
+  }
+  // args
+)
