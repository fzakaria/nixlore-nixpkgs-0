From: "Pranav Tenginkai" <tenginkai@dmz.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbd: 2.8.0-unstable-2025-08-12 -> 2.9.0
Date: Thu, 11 Sep 2025 14:00:23 +0000
Message-ID: <442045.patch.f03c6ef7ca7f@nixpkgs.nixlore.dev>
In-Reply-To: <442045@nixpkgs.nixlore.dev>
References: <442045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442045/commits/f03c6ef7ca7fd418b299a2a5224654341aa2d395
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kb/kbd/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
index 75e20132fe86..5e89ce36d19b 100644
--- a/pkgs/by-name/kb/kbd/package.nix
+++ b/pkgs/by-name/kb/kbd/package.nix
@@ -23,16 +23,16 @@
   withVlock ? true,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "kbd";
-  version = "2.8.0-unstable-2025-08-12";
+  version = "2.9.0";
 
   __structuredAttrs = true;
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git";
-    rev = "46295167a55643e941c8cdcfd2cb76bd138c851c";
-    hash = "sha256-m1aVfsEme/BnyJogOPvGcOrSJfli8B/TrGxOm4POt0w=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uUECxFdm/UhoHKLHLFe6/ygCQ+4mrQOZExKl+ReaTNw=";
   };
 
   # vlock is moved into its own output, since it depends on pam. This
@@ -146,4 +146,4 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ davidak ];
   };
-}
+})
