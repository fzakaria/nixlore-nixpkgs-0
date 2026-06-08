From: =?utf-8?q?Justin_Lex-Hammarskj=C3=B6ld?= <mail+github@jlh.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-vpn: Add iproute2 to runtime dependencies
Date: Mon, 08 Jun 2026 10:53:06 +0000
Message-ID: <529475.patch.00c4df0c09f5@nixpkgs.nixlore.dev>
In-Reply-To: <529475@nixpkgs.nixlore.dev>
References: <529475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529475/commits/00c4df0c09f5565079be64ff9ace14f327b38bb9
X-GitHub-Login: JustinLex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mullvad-vpn/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 58dd314a2d96..60e664cdb4b5 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -40,6 +40,7 @@
   makeWrapper,
   coreutils,
   gnugrep,
+  iproute2,
 
   versionCheckHook,
 }:
@@ -119,6 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   runtimeDependencies = [
     (lib.getLib systemd)
+    iproute2
     libGL
     libnotify
     libappindicator
