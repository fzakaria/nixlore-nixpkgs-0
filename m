From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] windows.dlfcn: modernise
Date: Wed, 29 Oct 2025 01:58:36 +0000
Message-ID: <456642.patch.2a9ab752532a@nixpkgs.nixlore.dev>
In-Reply-To: <456642@nixpkgs.nixlore.dev>
References: <456642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456642/commits/2a9ab752532a3ea15165d7ccee4d4c53ce8b892a
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/dlfcn/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/windows/dlfcn/default.nix b/pkgs/os-specific/windows/dlfcn/default.nix
index 1f4ea20d550d..69660ece925c 100644
--- a/pkgs/os-specific/windows/dlfcn/default.nix
+++ b/pkgs/os-specific/windows/dlfcn/default.nix
@@ -12,17 +12,17 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "dlfcn-win32";
     repo = "dlfcn-win32";
-    rev = "v${version}";
-    sha256 = "sha256-ljVTMBiGp8TPufrQcK4zQtcVH1To4zcfBAbUOb+v910=";
+    tag = "v${version}";
+    hash = "sha256-ljVTMBiGp8TPufrQcK4zQtcVH1To4zcfBAbUOb+v910=";
   };
 
   nativeBuildInputs = [ cmake ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/dlfcn-win32/dlfcn-win32";
     description = "Set of functions that allows runtime dynamic library loading";
-    license = licenses.mit;
-    platforms = platforms.windows;
-    maintainers = with maintainers; [ marius851000 ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.windows;
+    maintainers = with lib.maintainers; [ marius851000 ];
   };
 }
