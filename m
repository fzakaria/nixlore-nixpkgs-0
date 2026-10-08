From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins.hermes-nvim: don't set phases explicitly
Date: Thu, 08 Oct 2026 22:23:50 +0000
Message-ID: <571901.patch.e2edc121b8c2@nixpkgs.nixlore.dev>
In-Reply-To: <571901@nixpkgs.nixlore.dev>
References: <571901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571901/commits/e2edc121b8c21e2564efb2e26313098f830b9341
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use dontUnpack/dontFixup instead of overriding `phases`, and move the
download into installPhase with proper hooks.

See https://github.com/NixOS/nixpkgs/issues/28910

Assisted-by: claude-opus-5-5
---
 .../plugins/non-generated/hermes-nvim/default.nix   | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/hermes-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/hermes-nvim/default.nix
index f029d3f0360e..b153557b6500 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/hermes-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/hermes-nvim/default.nix
@@ -37,11 +37,11 @@ let
       cacert
       jq
     ];
-    phases = [
-      "buildPhase"
-      "installPhase"
-    ];
-    buildPhase = ''
+    dontUnpack = true;
+    dontFixup = true;
+    installPhase = ''
+      runHook preInstall
+
       mkdir -p "$out"
       jq -r '.agents[].icon | select(. != null)' \
         "${src}/src/acp/registry/registry.json" \
@@ -49,8 +49,9 @@ let
           curl -sfLo "$out/$(basename "$url")" "$url" \
             || echo "warning: failed $url" >&2
       done
+
+      runHook postInstall
     '';
-    installPhase = "true";
     outputHashMode = "recursive";
     outputHash = "sha256-N8eyv3wcohj0l/giOmwzwy3drduhHhA/klFYqffmHQ0=";
   };
