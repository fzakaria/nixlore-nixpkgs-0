From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnids: fix build with gcc15
Date: Tue, 03 Mar 2026 20:54:07 +0000
Message-ID: <496334.patch.f9129daad8ae@nixpkgs.nixlore.dev>
In-Reply-To: <496334@nixpkgs.nixlore.dev>
References: <496334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496334/commits/f9129daad8ae87f40016d8cee50b1ae715c0ba22
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/496058
---
 pkgs/by-name/li/libnids/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libnids/package.nix b/pkgs/by-name/li/libnids/package.nix
index d7603cc138a6..163bf61a4855 100644
--- a/pkgs/by-name/li/libnids/package.nix
+++ b/pkgs/by-name/li/libnids/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
     this is necessary for dsniff to compile; otherwise g_thread_init is a missing
     symbol when linking (?!?)
   */
-  env.NIX_CFLAGS_COMPILE = "-Dg_thread_init= ";
+  env.NIX_CFLAGS_COMPILE = "-Dg_thread_init= -std=gnu17 ";
 
   meta = {
     description = "E-component of Network Intrusion Detection System which emulates the IP stack of Linux 2.0.x";
