From: "Misaka13514" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] charles: add update script
Date: Wed, 07 Jan 2026 04:50:32 +0000
Message-ID: <477629.patch.99394cab9884@nixpkgs.nixlore.dev>
In-Reply-To: <477629@nixpkgs.nixlore.dev>
References: <477629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477629/commits/99394cab9884de6d9919dc47adde0eb5bf28dfd2
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/charles/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
index 380e381171b4..74c4740463dc 100644
--- a/pkgs/applications/networking/charles/default.nix
+++ b/pkgs/applications/networking/charles/default.nix
@@ -7,6 +7,7 @@
   openjdk17-bootstrap,
   jdk11,
   jdk8,
+  writeScript,
 }:
 
 let
@@ -16,6 +17,7 @@ let
       hash,
       platform ? "",
       jdk,
+      updateScript ? null,
       ...
     }@attrs:
     let
@@ -89,6 +91,7 @@ let
         license = lib.licenses.unfree;
         platforms = lib.platforms.unix;
       };
+      passthru.updateScript = updateScript;
     };
 
 in
@@ -99,6 +102,17 @@ in
       hash = "sha256-gvspRI3uF7bjE4UBuTGS5+n2h0nKudLtW3sqs2GZIyM=";
       platform = "_x86_64";
       jdk = openjdk17-bootstrap;
+
+      updateScript = writeScript "update-charles" ''
+        #!/usr/bin/env nix-shell
+        #!nix-shell -i bash -p curl gnugrep common-updater-scripts
+
+        set -eu -o pipefail
+
+        version=$(curl -A "Mozilla/5.0" -s https://www.charlesproxy.com/download/ | grep -oP 'Version \K[0-9.]+' | head -n1)
+
+        update-source-version charles5 "$version"
+      '';
     }
   );
   charles4 = (
