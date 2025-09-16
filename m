From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lief: Add nix-update-script
Date: Tue, 16 Sep 2025 15:27:41 +0000
Message-ID: <443471.patch.c761a3fb98cd@nixpkgs.nixlore.dev>
In-Reply-To: <443471@nixpkgs.nixlore.dev>
References: <443471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443471/commits/c761a3fb98cdb8cb476c057ed0077bccce22f19c
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lief/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/lief/package.nix b/pkgs/by-name/li/lief/package.nix
index bb1cfa8adf7f..82c31fcbd8cf 100644
--- a/pkgs/by-name/li/lief/package.nix
+++ b/pkgs/by-name/li/lief/package.nix
@@ -5,6 +5,7 @@
   python3,
   cmake,
   ninja,
+  nix-update-script,
 }:
 
 let
@@ -67,6 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   pythonImportsCheck = [ "lief" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Library to Instrument Executable Formats";
     homepage = "https://lief.quarkslab.com/";
