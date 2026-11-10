From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genealogos-cli: fix build with system aws-lc
Date: Tue, 10 Nov 2026 15:42:35 +0000
Message-ID: <586192.patch.c52facf934da@nixpkgs.nixlore.dev>
In-Reply-To: <586192@nixpkgs.nixlore.dev>
References: <586192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586192/commits/c52facf934daa18ef0f8ae564be140b5064449fe
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/genealogos-cli/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/genealogos-cli/package.nix b/pkgs/by-name/ge/genealogos-cli/package.nix
index 868d0db06c0b..0a7da784836e 100644
--- a/pkgs/by-name/ge/genealogos-cli/package.nix
+++ b/pkgs/by-name/ge/genealogos-cli/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
 
   pkg-config,
+  aws-lc,
   openssl,
   crate ? "cli",
 }:
@@ -32,7 +33,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
+  buildInputs = [
+    aws-lc
+    openssl
+  ];
 
   # Since most tests were removed, just skip testing
   doCheck = false;
