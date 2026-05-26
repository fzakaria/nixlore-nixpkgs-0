From: "Bobbe" <maxschlecht@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] klipper: add klipper-canbus-query wrapper binary
Date: Tue, 26 May 2026 12:57:33 +0000
Message-ID: <524434.patch.92d82382a942@nixpkgs.nixlore.dev>
In-Reply-To: <524434@nixpkgs.nixlore.dev>
References: <524434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524434/commits/92d82382a9428a68f28ad931b588c06baf46de35
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 7705d40a9e75..6a71af6de33a 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -90,6 +90,7 @@ stdenv.mkDerivation rec {
       p: with p; [
         numpy
         matplotlib
+        python-can
       ]
     )).interpreter;
 
@@ -127,6 +128,11 @@ stdenv.mkDerivation rec {
       --subst-var-by "script" "calibrate_shaper.py"
     chmod 755 "$out/bin/klipper-calibrate-shaper"
 
+    substitute "$pythonScriptWrapper" "$out/bin/klipper-canbus-query" \
+      --subst-var "out" \
+      --subst-var-by "script" "canbus_query.py"
+    chmod 755 "$out/bin/klipper-canbus-query"
+
     runHook postInstall
   '';
 
