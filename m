From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] udis86: unstable-2014-12-25 -> 1.7.2-unstable-2022-10-13
Date: Wed, 02 Sep 2026 23:15:16 +0000
Message-ID: <559318.patch.2499f9bc2855@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/2499f9bc28559d2e77b854c3c23df98f4e1d05f3
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex with gpt-5.6-sol-high
---
 pkgs/by-name/ud/udis86/package.nix | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ud/udis86/package.nix b/pkgs/by-name/ud/udis86/package.nix
index 46f422c241fb..03d3a2e89cf9 100644
--- a/pkgs/by-name/ud/udis86/package.nix
+++ b/pkgs/by-name/ud/udis86/package.nix
@@ -2,30 +2,21 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   python3,
 }:
 
 stdenv.mkDerivation {
   pname = "udis86";
-  version = "unstable-2014-12-25";
+  version = "1.7.2-unstable-2022-10-13";
 
   src = fetchFromGitHub {
-    owner = "vmt";
+    owner = "canihavesomecoffee";
     repo = "udis86";
-    rev = "56ff6c87c11de0ffa725b14339004820556e343d";
-    hash = "sha256-bmm1rgzZeStQJXEmcT8vnplsnmgN3LJlYs7COmqsDU8=";
+    rev = "5336633af70f3917760a6d441ff02d93477b0c86";
+    hash = "sha256-HifdUQPGsKQKQprByeIznvRLONdOXeolOsU5nkwIv3g=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "support-python3-for-building";
-      url = "https://github.com/vmt/udis86/commit/3c05ce60372cb2eba39d6eb87ac05af8a664e1b1.patch";
-      hash = "sha256-uF4Cwt7UMkyd0RX6cCMQt9xvkkUNQvTDH/Z/6nHtVT8=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     python3
@@ -43,7 +34,7 @@ stdenv.mkDerivation {
   ];
 
   meta = {
-    homepage = "https://udis86.sourceforge.net";
+    homepage = "https://github.com/canihavesomecoffee/udis86";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ timor ];
     mainProgram = "udcli";
