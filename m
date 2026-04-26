From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vega-cli: patched to use direct jq
Date: Sun, 26 Apr 2026 16:24:26 +0000
Message-ID: <513730.patch.019e2017e2c7@nixpkgs.nixlore.dev>
In-Reply-To: <513730@nixpkgs.nixlore.dev>
References: <513730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513730/commits/019e2017e2c70eeb24bc10c3096f07762f6c41da
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vega-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vega-cli/package.nix b/pkgs/by-name/ve/vega-cli/package.nix
index d16fb6c64a87..8e639378bdf5 100644
--- a/pkgs/by-name/ve/vega-cli/package.nix
+++ b/pkgs/by-name/ve/vega-cli/package.nix
@@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
 
     # Patch lerna.json to not use nx
     mv lerna.json lerna.old.json
-    jq '. + {useNx: false}' < lerna.old.json > lerna.json
+    ${jq}/bin/jq '. + {useNx: false}' < lerna.old.json > lerna.json
   '';
 
   npmDepsHash = "sha256-mBe1fHnhor7ZR8CuRNs1zD7JzaZXZI5VM7mdAieVKqE=";
