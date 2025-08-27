From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] _0xproto: add updateScript
Date: Wed, 27 Aug 2025 18:54:27 +0000
Message-ID: <437619.patch.453b5f7c260f@nixpkgs.nixlore.dev>
In-Reply-To: <437619@nixpkgs.nixlore.dev>
References: <437619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437619/commits/453b5f7c260fda2cd165768a1d5fabcd15bea03f
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_0/_0xproto/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/_0/_0xproto/package.nix b/pkgs/by-name/_0/_0xproto/package.nix
index 93bb9f31b3ef..bc3f8d2fe86d 100644
--- a/pkgs/by-name/_0/_0xproto/package.nix
+++ b/pkgs/by-name/_0/_0xproto/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  nix-update-script,
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "0xproto";
@@ -23,6 +24,10 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Free and Open-source font for programming";
     homepage = "https://github.com/0xType/0xProto";
