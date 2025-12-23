From: "Qubic" <77882752+AwesomeQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purpur: 1.21.3r2358 -> 1.21.10r2535
Date: Tue, 23 Dec 2025 00:08:11 +0000
Message-ID: <473449.patch.6288ad568326@nixpkgs.nixlore.dev>
In-Reply-To: <473449@nixpkgs.nixlore.dev>
References: <473449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473449/commits/6288ad568326dc945a56763c6d8108c60deead87
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

	zmieniono:       pkgs/by-name/pu/purpur/package.nix
---
 pkgs/by-name/pu/purpur/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pu/purpur/package.nix b/pkgs/by-name/pu/purpur/package.nix
index 72ce9190bc43..4cf4da79b359 100644
--- a/pkgs/by-name/pu/purpur/package.nix
+++ b/pkgs/by-name/pu/purpur/package.nix
@@ -7,15 +7,15 @@
   makeWrapper,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "purpur";
-  version = "1.21.3r2358";
+  version = "1.21.10r2535";
 
   src = fetchurl {
     url = "https://api.purpurmc.org/v2/purpur/${
-      builtins.replaceStrings [ "r" ] [ "/" ] version
+      builtins.replaceStrings [ "r" ] [ "/" ] finalAttrs.version
     }/download";
-    sha256 = "sha256-RFrP7q1jgKUztF518HA6Jmj1qXa51l1HegMH1wMr5W4=";
+    sha256 = "sha256-QVl4Nnewi2OVeC5hUMsoZGxw7ZiLeUjAngGqWl6Q9Ug=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -49,4 +49,4 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     mainProgram = "minecraft-server";
   };
-}
+})
