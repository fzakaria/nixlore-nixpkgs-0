From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: fix conditional correctly this time
Date: Wed, 06 Aug 2025 19:11:41 +0000
Message-ID: <431543.patch.866d35cdd348@nixpkgs.nixlore.dev>
In-Reply-To: <431543@nixpkgs.nixlore.dev>
References: <431543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431543/commits/866d35cdd3481685d1720ec42fc8565683ab9a0e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh. I'm sorry.
---
 pkgs/development/libraries/mesa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index ffc2ecfb463f..31e15d8242a3 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -225,7 +225,7 @@ stdenv.mkDerivation {
     (lib.mesonEnable "valgrind" withValgrind)
 
     # Enable Intel RT stuff when available
-    (lib.mesonEnable "intel-rt" (stdenv.hostPlatform.isx86_64 or stdenv.hostPlatform.isAarch64))
+    (lib.mesonEnable "intel-rt" (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64))
 
     # meson auto_features enables these, but we do not want them
     (lib.mesonEnable "gallium-mediafoundation" false) # Windows only
