From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] imager: actually pass list to lib.optionals
Date: Sat, 08 Aug 2026 02:12:15 +0000
Message-ID: <550369.patch.7b321488c4ad@nixpkgs.nixlore.dev>
In-Reply-To: <550369@nixpkgs.nixlore.dev>
References: <550369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550369/commits/7b321488c4adb90531310deb6bc2ff4a7bf407f5
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imager/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/im/imager/package.nix b/pkgs/by-name/im/imager/package.nix
index 8fb7ad4cd2ea..f75a2bb7bf1c 100644
--- a/pkgs/by-name/im/imager/package.nix
+++ b/pkgs/by-name/im/imager/package.nix
@@ -64,10 +64,9 @@ stdenv.mkDerivation (finalAttrs: {
     ./numpy-header.patch
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    (lib.optionals stdenv.cc.isClang "-Wno-unused-command-line-argument")
-    "-std=gnu17"
-  ];
+  env.NIX_CFLAGS_COMPILE = toString (
+    [ "-std=gnu17" ] ++ lib.optionals stdenv.cc.isClang [ "-Wno-unused-command-line-argument" ]
+  );
 
   # Workaround for https://github.com/NixOS/nixpkgs/issues/304528
   env.GAG_CPP = if stdenv.hostPlatform.isDarwin then "${gfortran.outPath}/bin/cpp" else "cpp";
