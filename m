From: "Nils Cremer" <nils.crmr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sv-lang: add clang-tools to nativeBuildInputs
Date: Sat, 15 Nov 2025 17:57:50 +0000
Message-ID: <461994.patch.ab8a6ebf62f8@nixpkgs.nixlore.dev>
In-Reply-To: <461994@nixpkgs.nixlore.dev>
References: <461994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461994/commits/ab8a6ebf62f89fd98d81664ee86e9f286142f4ff
X-GitHub-Login: nilscrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/sv-lang/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
index 8ab3836fc923..1c6c57ab4994 100644
--- a/pkgs/by-name/sv/sv-lang/package.nix
+++ b/pkgs/by-name/sv/sv-lang/package.nix
@@ -7,6 +7,7 @@
   cmake,
   ninja,
   fmt,
+  llvmPackages,
   mimalloc,
   python3,
 }:
@@ -38,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    llvmPackages.clang-tools
     python3
     ninja
   ];
@@ -63,6 +65,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ sharzy ];
     mainProgram = "slang";
     platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
