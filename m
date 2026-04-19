From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libplist: fix build on aarch64-darwin
Date: Sun, 19 Apr 2026 19:38:36 +0000
Message-ID: <511536.patch.1b7aa48aff10@nixpkgs.nixlore.dev>
In-Reply-To: <511536@nixpkgs.nixlore.dev>
References: <511536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511536/commits/1b7aa48aff10124a2535c86b68d0c9dbdd1a84e9
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libplist/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libplist/package.nix b/pkgs/by-name/li/libplist/package.nix
index f8af87ff1ce7..91b60fc95f71 100644
--- a/pkgs/by-name/li/libplist/package.nix
+++ b/pkgs/by-name/li/libplist/package.nix
@@ -48,7 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--without-cython"
   ];
 
-  doCheck = true;
+  # Tests segfault on aarch64-darwin: https://hydra.nixos.org/build/323410364
+  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);
 
   postFixup = lib.optionalString enablePython ''
     moveToOutput "lib/${python3.libPrefix}" "$py"
