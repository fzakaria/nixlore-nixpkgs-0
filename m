From: =?utf-8?q?Luka_Bla=C5=A1kovi=C4=87?= <lblasc@tvbeat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zerofs: 0.23.3 -> 1.0.0
Date: Wed, 14 Jan 2026 06:27:41 +0000
Message-ID: <479943.patch.a61c0ccb3608@nixpkgs.nixlore.dev>
In-Reply-To: <479943@nixpkgs.nixlore.dev>
References: <479943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479943/commits/a61c0ccb3608909f11eeca14fe2a61a997a4e2a1
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zerofs/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ze/zerofs/package.nix b/pkgs/by-name/ze/zerofs/package.nix
index 792b395fabb9..9f2f3af1ce83 100644
--- a/pkgs/by-name/ze/zerofs/package.nix
+++ b/pkgs/by-name/ze/zerofs/package.nix
@@ -4,30 +4,27 @@
   cmake,
   fetchFromGitHub,
   nix-update-script,
-  rust-jemalloc-sys,
   rustPlatform,
   versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zerofs";
-  version = "0.23.3";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "Barre";
     repo = "ZeroFS";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y7uPewlElVdmoOPuPkxXX6SPnXpxOuYa82BftBz17Jg=";
+    hash = "sha256-yCniPXw5CgB1SzkoYMpfgO2H/+l5UzUSgerrgFL1vfk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/zerofs";
 
-  cargoHash = "sha256-LmHF6nXfXzd4lQ9ZlZXv37QCej6aFZJmBvFL0XqOK3A=";
+  cargoHash = "sha256-/o4WcOJ9kNfh9xzEMhZywUDhGyjv8JKkW8aXqYVpCqE=";
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ rust-jemalloc-sys ];
-
   env = {
     RUSTFLAGS = "--cfg tokio_unstable";
   };
