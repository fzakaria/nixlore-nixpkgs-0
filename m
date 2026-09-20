From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sct: mark as broken on aarch64-linux (last successful Hydra build 2022)
Date: Sun, 20 Sep 2026 06:52:05 +0000
Message-ID: <565150.patch.a6dabffc3b68@nixpkgs.nixlore.dev>
In-Reply-To: <565150@nixpkgs.nixlore.dev>
References: <565150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565150/commits/a6dabffc3b688235a03c338c6d1c24c34108f2fb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sct/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sc/sct/package.nix b/pkgs/by-name/sc/sct/package.nix
index 1006f73c571c..2b0075c53fee 100644
--- a/pkgs/by-name/sc/sct/package.nix
+++ b/pkgs/by-name/sc/sct/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation {
   makeFlags = [ "PREFIX=$(out)" ];
 
   meta = {
+    # last successful hydra build on aarch64-linux was in 2022
+    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
     homepage = "https://www.umaxx.net/";
     description = "Minimal utility to set display colour temperature";
     maintainers = with lib.maintainers; [
