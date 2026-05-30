From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nginx-config-formatter: enable and fix strictDeps
Date: Sat, 30 May 2026 09:24:22 +0000
Message-ID: <525888.patch.a379fabfdb60@nixpkgs.nixlore.dev>
In-Reply-To: <525888@nixpkgs.nixlore.dev>
References: <525888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525888/commits/a379fabfdb60aee0cb88ab0b0246bd5da750c6e8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/nginx-config-formatter/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ng/nginx-config-formatter/package.nix b/pkgs/by-name/ng/nginx-config-formatter/package.nix
index bc33bd6c786c..254fec050b4d 100644
--- a/pkgs/by-name/ng/nginx-config-formatter/package.nix
+++ b/pkgs/by-name/ng/nginx-config-formatter/package.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ python3 ];
 
+  nativeCheckInputs = [ python3 ];
+
+  strictDeps = true;
+
   doCheck = true;
   checkPhase = ''
     python3 $src/test_nginxfmt.py
