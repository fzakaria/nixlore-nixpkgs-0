From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfalyzer: mark as broken on darwin
Date: Sat, 24 Oct 2026 16:31:20 +0000
Message-ID: <578374.patch.dc561a97ba29@nixpkgs.nixlore.dev>
In-Reply-To: <578374@nixpkgs.nixlore.dev>
References: <578374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578374/commits/dc561a97ba29e4167694087d9139547cda756aae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfalyzer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pd/pdfalyzer/package.nix b/pkgs/by-name/pd/pdfalyzer/package.nix
index 1c98d2a0b5a5..01ab5c5a4c5b 100644
--- a/pkgs/by-name/pd/pdfalyzer/package.nix
+++ b/pkgs/by-name/pd/pdfalyzer/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3Packages,
   fetchFromGitHub,
   pkgs,
@@ -50,5 +51,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "pdfalyzer";
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
