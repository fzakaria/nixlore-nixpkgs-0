From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python3Packages.home-assistant-chip-wheels: provide ast-serialize
Date: Sun, 17 May 2026 21:11:31 +0000
Message-ID: <521373.patch.4b583d748c40@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/4b583d748c40e8ddf8c309a710f81027ec9cf981
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mypy 2.0 wants ast-serialize in some cases but does not propagate it
itself.
---
 .../python-modules/home-assistant-chip-wheels/default.nix       | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
index 8ccc67b828a0..0ff3cc2c9dab 100644
--- a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
@@ -1,6 +1,7 @@
 {
   aiohttp,
   alive-progress,
+  ast-serialize,
   build,
   clang-tools,
   click,
@@ -196,6 +197,7 @@ stdenv.mkDerivation rec {
       dependencies = [
         aiohttp
         alive-progress
+        ast-serialize
         colorama
         coloredlogs
         click
