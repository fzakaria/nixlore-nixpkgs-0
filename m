From: "Talles Coelho" <talles.hoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flycast: display package version in Settings > About
Date: Sun, 13 Sep 2026 15:32:54 +0000
Message-ID: <562920.patch.1ef0c9efb974@nixpkgs.nixlore.dev>
In-Reply-To: <562920@nixpkgs.nixlore.dev>
References: <562920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562920/commits/1ef0c9efb97451806ff908cb36a8f48d161b274e
X-GitHub-Login: tallesCoelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flycast/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flycast/package.nix b/pkgs/by-name/fl/flycast/package.nix
index 77b053bafb7e..6cd6a50a6e0c 100644
--- a/pkgs/by-name/fl/flycast/package.nix
+++ b/pkgs/by-name/fl/flycast/package.nix
@@ -55,7 +55,12 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ moltenvk ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postPatch = ''
+    substituteInPlace core/version.h.in --replace-fail \
+      '@GIT_VERSION@' \
+      '${finalAttrs.version}'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace CMakeLists.txt \
       --replace-fail \
         '"$ENV{VULKAN_SDK}/lib/libMoltenVK.dylib"' \
