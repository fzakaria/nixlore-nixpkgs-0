From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccze: split man, dev & lib outputs
Date: Wed, 28 Jan 2026 16:54:41 +0000
Message-ID: <484785.patch.7fb4ebf9fc65@nixpkgs.nixlore.dev>
In-Reply-To: <484785@nixpkgs.nixlore.dev>
References: <484785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484785/commits/7fb4ebf9fc65aa50fafad7a6c4f6bdbe5fdf06d4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccze/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cc/ccze/package.nix b/pkgs/by-name/cc/ccze/package.nix
index 79aeb2f40538..7df2b5e1e0ee 100644
--- a/pkgs/by-name/cc/ccze/package.nix
+++ b/pkgs/by-name/cc/ccze/package.nix
@@ -42,6 +42,13 @@ stdenv.mkDerivation (finalAttrs: {
   # provide correct pcre2-config for cross
   env.PCRE_CONFIG = lib.getExe' (lib.getDev pcre2) "pcre2-config";
 
+  outputs = [
+    "out"
+    "man"
+    "dev"
+    "lib"
+  ];
+
   meta = {
     mainProgram = "ccze";
     description = "Fast, modular log colorizer";
