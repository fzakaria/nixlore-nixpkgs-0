From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-verge-rev: fix build
Date: Thu, 26 Feb 2026 22:41:27 +0000
Message-ID: <494505.patch.6e220ecc3a69@nixpkgs.nixlore.dev>
In-Reply-To: <494505@nixpkgs.nixlore.dev>
References: <494505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494505/commits/6e220ecc3a69e1ef65278aa8de7076c199c67a0a
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-verge-rev/unwrapped.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
index be53a106eb6f..ce25ef0e2c64 100644
--- a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
@@ -49,6 +49,7 @@ rustPlatform.buildRustPackage {
 
   env = {
     OPENSSL_NO_VENDOR = 1;
+    NODE_OPTIONS = "--max-old-space-size=4096";
   };
 
   patches = [
