From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: remove --legacy-peer-deps
Date: Sat, 23 May 2026 02:34:41 +0000
Message-ID: <523213.patch.be3620d19fe1@nixpkgs.nixlore.dev>
In-Reply-To: <523213@nixpkgs.nixlore.dev>
References: <523213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523213/commits/be3620d19fe11673f84ceb67e6fefda36a161049
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bits-ui v2.16.3 declares @internationalized/date as a peer dependency.
With --legacy-peer-deps, npm uses v6 behaviour and skips installing
peer deps entirely, so the package was absent from node_modules.
---
 pkgs/by-name/op/open-webui/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 8a7d0cb36e52..3d7906cf5e2e 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -32,11 +32,7 @@ let
 
     npmDepsHash = "sha256-kAUbFAFNo5RHMGqO7sPHSxSEZw9Ky6Pxp/vddDyw90E=";
 
-    # See https://github.com/open-webui/open-webui/issues/15880
-    npmFlags = [
-      "--force"
-      "--legacy-peer-deps"
-    ];
+    npmFlags = [ "--force" ];
 
     # Disabling `pyodide:fetch` as it downloads packages during `buildPhase`
     # Until this is solved, running python packages from the browser will not work.
