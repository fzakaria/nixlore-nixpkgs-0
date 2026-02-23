From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iortcw: fix build
Date: Mon, 23 Feb 2026 13:53:40 +0000
Message-ID: <493330.patch.1bcb441b7b5b@nixpkgs.nixlore.dev>
In-Reply-To: <493330@nixpkgs.nixlore.dev>
References: <493330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493330/commits/1bcb441b7b5bf7f645292c63e32e9b6d711d71d5
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iortcw/sp.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/io/iortcw/sp.nix b/pkgs/by-name/io/iortcw/sp.nix
index 863f61dafdc2..2749778dea5e 100644
--- a/pkgs/by-name/io/iortcw/sp.nix
+++ b/pkgs/by-name/io/iortcw/sp.nix
@@ -19,10 +19,17 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "iortcw";
     repo = "iortcw";
-    rev = finalAttrs.version;
-    sha256 = "0g5wgqb1gm34pd05dj2i8nj3qhsz0831p3m7bsgxpjcg9c00jpyw";
+    tag = finalAttrs.version;
+    hash = "sha256-3F8JAEuPydufXqeOGwYCX0M8pEVRyFZAu2TUFxZ+vDw=";
   };
 
+  # Constexpr is a reserved keyword since C++11 that can't be overwritten. Replacing constexpr with
+  # const_expr is necessary in this case for the build to function.
+  postPatch = ''
+    substituteInPlace code/tools/lcc/src/{c.h,init.c,simp.c,stmt.c} \
+      --replace-fail 'constexpr' 'const_expr'
+  '';
+
   enableParallelBuilding = true;
 
   sourceRoot = "${finalAttrs.src.name}/SP";
