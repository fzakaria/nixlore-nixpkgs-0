From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcat: use lib.addMetaAttrs
Date: Wed, 11 Nov 2026 13:29:50 +0000
Message-ID: <586720.patch.58b6f4a68aba@nixpkgs.nixlore.dev>
In-Reply-To: <586720@nixpkgs.nixlore.dev>
References: <586720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586720/commits/58b6f4a68ababcf7184943b8375c0db1e6697115
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcat/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ne/netcat/package.nix b/pkgs/by-name/ne/netcat/package.nix
index 0e4cc957d0d1..226558e9c3c1 100644
--- a/pkgs/by-name/ne/netcat/package.nix
+++ b/pkgs/by-name/ne/netcat/package.nix
@@ -1,10 +1,9 @@
 {
+  lib,
   libressl,
 }:
 
-libressl.nc.overrideAttrs {
-  meta = {
-    description = "Utility which reads and writes data across network connections — LibreSSL implementation";
-    mainProgram = "nc";
-  };
-}
+lib.addMetaAttrs {
+  description = "Utility which reads and writes data across network connections — LibreSSL implementation";
+  mainProgram = "nc";
+} libressl.nc
