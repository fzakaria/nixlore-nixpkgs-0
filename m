From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clojure: switch updater to nix-update-script
Date: Mon, 31 Aug 2026 11:14:46 +0000
Message-ID: <558355.patch.21bd9cc86c71@nixpkgs.nixlore.dev>
In-Reply-To: <558355@nixpkgs.nixlore.dev>
References: <558355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558355/commits/21bd9cc86c7103e1578ecb457c36cbf5299fb082
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clojure/package.nix | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/cl/clojure/package.nix b/pkgs/by-name/cl/clojure/package.nix
index 15540c124036..b5d03bf08e1d 100644
--- a/pkgs/by-name/cl/clojure/package.nix
+++ b/pkgs/by-name/cl/clojure/package.nix
@@ -9,8 +9,8 @@
   jdk,
   rlwrap,
   makeWrapper,
-  writeScript,
   versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -85,23 +85,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
-  passthru.updateScript = writeScript "update-clojure" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p curl common-updater-scripts jq
-
-    set -euo pipefail
-    shopt -s inherit_errexit
-
-    # `jq -r '.[0].name'` results in `v0.0`
-    latest_version="$(curl \
-      ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
-      -fsL "https://api.github.com/repos/clojure/brew-install/tags" \
-      | jq -r '.[1].name')"
-
-    update-source-version clojure "$latest_version"
-  '';
-
-  passthru.jdk = jdk;
+  passthru = {
+    inherit jdk;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Lisp dialect for the JVM";
