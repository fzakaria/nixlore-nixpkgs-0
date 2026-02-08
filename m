From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ddrescue: split man & info outputs
Date: Sun, 08 Feb 2026 15:16:33 +0000
Message-ID: <488365.patch.2b9b152c0052@nixpkgs.nixlore.dev>
In-Reply-To: <488365@nixpkgs.nixlore.dev>
References: <488365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488365/commits/2b9b152c0052bb2e2eb3a4fabcbca93ca0e3a4ca
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddrescue/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/dd/ddrescue/package.nix b/pkgs/by-name/dd/ddrescue/package.nix
index 20244f9ac3d2..85d7ba7ea9ce 100644
--- a/pkgs/by-name/dd/ddrescue/package.nix
+++ b/pkgs/by-name/dd/ddrescue/package.nix
@@ -19,6 +19,12 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true; # not cross;
   configureFlags = [ "CXX=${stdenv.cc.targetPrefix}c++" ];
 
+  outputs = [
+    "out"
+    "man"
+    "info"
+  ];
+
   meta = {
     description = "GNU ddrescue, a data recovery tool";
     longDescription = ''
