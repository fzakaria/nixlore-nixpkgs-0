From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud31Packages.apps.recognize: delete temporary build artifacts to remove build time only dependencies from closure
Date: Mon, 08 Sep 2025 19:56:27 +0000
Message-ID: <441292.patch.3325f3ad9fa0@nixpkgs.nixlore.dev>
In-Reply-To: <441292@nixpkgs.nixlore.dev>
References: <441292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441292/commits/3325f3ad9fa0d4643e3cfd41227adab4b65cbf12
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 502d592af4c4..c0deead18dd4 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -99,6 +99,7 @@ stdenv.mkDerivation rec {
     export CPPFLAGS="-I${lib.getDev nodejs}/include/node -Ideps/include"
     cd node_modules/@tensorflow/tfjs-node
     node-pre-gyp install --prefer-offline --build-from-source --nodedir=${nodejs}
+    rm -r ./build-tmp-napi-v*/
     cd -
 
     # Test tfjs returns exit code 0
