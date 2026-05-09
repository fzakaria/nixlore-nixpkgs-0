From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bombono: fix build
Date: Sat, 09 May 2026 18:46:56 +0000
Message-ID: <518471.patch.74650a5ad1f0@nixpkgs.nixlore.dev>
In-Reply-To: <518471@nixpkgs.nixlore.dev>
References: <518471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518471/commits/74650a5ad1f0f10692d18b470d78a3aa658d89b5
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bombono/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bombono/package.nix b/pkgs/by-name/bo/bombono/package.nix
index f7fe83f4ab9e..4f2213c4d577 100644
--- a/pkgs/by-name/bo/bombono/package.nix
+++ b/pkgs/by-name/bo/bombono/package.nix
@@ -49,7 +49,9 @@ stdenv.mkDerivation {
 
   postPatch = ''
     substituteInPlace src/mbase/SConscript \
-      --replace "lib_mbase_env['CPPDEFINES']" "list(lib_mbase_env['CPPDEFINES'])"
+      --replace-fail "lib_mbase_env['CPPDEFINES']" "list(lib_mbase_env['CPPDEFINES'])"
+    # adapt to recent C standards
+    substituteInPlace Autoconfig --replace-fail "void (*signal ()) ();" "void (*signal(int,  void (*)(int)))(int);"
   '';
 
   nativeBuildInputs = [
