From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amber-lang: fix build with system libgit2
Date: Tue, 10 Nov 2026 17:57:12 +0000
Message-ID: <586293.patch.67b97ed90bfe@nixpkgs.nixlore.dev>
In-Reply-To: <586293@nixpkgs.nixlore.dev>
References: <586293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586293/commits/67b97ed90bfead3fb18a8b5135645c793a7641f8
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amber-lang/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
index f35e9b533e2f..5f644a09f661 100644
--- a/pkgs/by-name/am/amber-lang/package.nix
+++ b/pkgs/by-name/am/amber-lang/package.nix
@@ -2,6 +2,8 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  pkg-config,
+  libgit2,
   bc,
   util-linux,
   makeWrapper,
@@ -32,8 +34,11 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
+    pkg-config
   ];
 
+  buildInputs = [ libgit2 ];
+
   nativeCheckInputs = [
     bash
     bc
