From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cudnn-frontend: make passthru.updateScript skip pre-releases
Date: Mon, 19 Oct 2026 11:12:03 +0000
Message-ID: <575954.patch.0b81c77ed569@nixpkgs.nixlore.dev>
In-Reply-To: <575954@nixpkgs.nixlore.dev>
References: <575954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575954/commits/0b81c77ed569ed89b37255c2a6e5a7fbd89ec9c3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/packages/cudnn-frontend/package.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index 4c20c83c48ee..affa958ed6d5 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -139,6 +139,8 @@ backendStdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = gitUpdater {
     inherit (finalAttrs) pname version;
     rev-prefix = "v";
+    # Skip pre-releases (e.g. 1.32.0.dev74371060, 1.31.0-rc.72477416)
+    ignoredVersions = "(\\.dev|-rc)";
   };
 
   meta = {
