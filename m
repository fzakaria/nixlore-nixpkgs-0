From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] sonic-pi: switch to ruby_3_4
Date: Sat, 17 Oct 2026 22:28:06 +0000
Message-ID: <575425.patch.c9fbf8910dd5@nixpkgs.nixlore.dev>
In-Reply-To: <575425@nixpkgs.nixlore.dev>
References: <575425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575425/commits/c9fbf8910dd5c3af2e3c4cf541742934a1f30e44
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonic-pi/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sonic-pi/package.nix b/pkgs/by-name/so/sonic-pi/package.nix
index 176969eb3a3b..6db47ac2624e 100644
--- a/pkgs/by-name/so/sonic-pi/package.nix
+++ b/pkgs/by-name/so/sonic-pi/package.nix
@@ -18,7 +18,7 @@
   crossguid,
   reproc,
   platform-folders,
-  ruby_3_3,
+  ruby_3_4,
   alsa-lib,
   libsndfile,
   rtmidi,
@@ -32,7 +32,9 @@
 }@args:
 
 let
-  ruby = args.ruby_3_3.withPackages (ps: [
+  ruby = args.ruby_3_4.withPackages (ps: [
+    # Vendored minitest requires mutex_m, which is no longer a default gem in Ruby 3.4.
+    ps.mutex_m
     ps.prime
     ps.racc
     ps.rake
