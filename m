From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradm: mark as broken on aarch64-linux (last successful Hydra build 2018)
Date: Sun, 20 Sep 2026 06:36:32 +0000
Message-ID: <565149.patch.32f1472e0ebc@nixpkgs.nixlore.dev>
In-Reply-To: <565149@nixpkgs.nixlore.dev>
References: <565149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565149/commits/32f1472e0ebc301abe94d5ed2aa116953ab78556
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gr/gradm/package.nix b/pkgs/by-name/gr/gradm/package.nix
index 72a72ec0afe7..eca591c5d42a 100644
--- a/pkgs/by-name/gr/gradm/package.nix
+++ b/pkgs/by-name/gr/gradm/package.nix
@@ -54,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = "rmdir $out/dev";
 
   meta = {
+    # last successful hydra build on aarch64-linux was in 2018
+    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
     description = "grsecurity RBAC administration and policy analysis utility";
     homepage = "https://grsecurity.net";
     license = lib.licenses.gpl2Only;
