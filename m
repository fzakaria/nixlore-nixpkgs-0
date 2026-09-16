From: "Eli Saado" <eli5saado@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost-desktop: fix aarch64 build by ignoring musl in patchelf
Date: Wed, 16 Sep 2026 22:27:47 +0000
Message-ID: <564042.patch.9c89539237ac@nixpkgs.nixlore.dev>
In-Reply-To: <564042@nixpkgs.nixlore.dev>
References: <564042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564042/commits/9c89539237ac92e8e7ad0013afc0ee8b36fd1e88
X-GitHub-Login: elisaado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattermost-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
index deda2318d039..7a10922d9eac 100644
--- a/pkgs/by-name/ma/mattermost-desktop/package.nix
+++ b/pkgs/by-name/ma/mattermost-desktop/package.nix
@@ -36,7 +36,7 @@ buildNpmPackage rec {
     autoPatchelfHook
   ];
 
-  autoPatchelfIgnoreMissingDeps = [ "libc.musl-x86_64.so.1" ];
+  autoPatchelfIgnoreMissingDeps = [ "libc.musl-*.so.*" ];
 
   buildInputs = [
     stdenv.cc.cc
