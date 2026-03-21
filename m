From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] eden: check for nx_tzdb updates
Date: Sat, 21 Mar 2026 14:26:36 +0000
Message-ID: <501957.patch.4ca49b1b89f9@nixpkgs.nixlore.dev>
In-Reply-To: <501957@nixpkgs.nixlore.dev>
References: <501957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501957/commits/4ca49b1b89f94971814caf5bf0102e76782b3cfb
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/ed/eden/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
index f28f655a49ca..c6855f08a11b 100644
--- a/pkgs/by-name/ed/eden/package.nix
+++ b/pkgs/by-name/ed/eden/package.nix
@@ -23,7 +23,6 @@
   lz4,
   mcl-cpp-utility-lib,
   mbedtls,
-  nix-update-script,
   nlohmann_json,
   oaknut,
   openssl,
@@ -179,7 +178,15 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     inherit nx_tzdb compat-list;
 
-    updateScript = nix-update-script { };
+    updateScript = writeScript "update-eden" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p nix-update
+
+      set -eu -o pipefail
+
+      nix-update eden
+      nix-update eden.nx_tzdb
+    '';
   };
 
   meta = {
