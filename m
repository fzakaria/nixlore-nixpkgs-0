From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sollya: fix build with gcc 15
Date: Tue, 20 Jan 2026 22:40:48 +0000
Message-ID: <482099.patch.7f0a090389ba@nixpkgs.nixlore.dev>
In-Reply-To: <482099@nixpkgs.nixlore.dev>
References: <482099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482099/commits/7f0a090389ba14456052f7d2a7713aacaeba33fd
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sollya/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/so/sollya/package.nix b/pkgs/by-name/so/sollya/package.nix
index f944966ba790..9dc898b36eb6 100644
--- a/pkgs/by-name/so/sollya/package.nix
+++ b/pkgs/by-name/so/sollya/package.nix
@@ -30,6 +30,10 @@ stdenv.mkDerivation rec {
     "--with-xml2-config=${lib.getExe' (lib.getDev libxml2) "xml2-config"}"
   ];
 
+  makeFlags = [
+    "CFLAGS=-std=c17"
+  ];
+
   doCheck = true;
 
   meta = {
