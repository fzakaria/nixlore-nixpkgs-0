From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veloren: use the mold linker
Date: Tue, 01 Dec 2026 04:58:06 +0000
Message-ID: <595943.patch.c64e60ccbb0f@nixpkgs.nixlore.dev>
In-Reply-To: <595943@nixpkgs.nixlore.dev>
References: <595943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595943/commits/c64e60ccbb0f45dc31cdba5e0d0151fba4cf4366
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veloren/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
index 5bd1c79625a6..27fd3049aecf 100644
--- a/pkgs/by-name/ve/veloren/package.nix
+++ b/pkgs/by-name/ve/veloren/package.nix
@@ -19,6 +19,7 @@
   libxcursor,
   libxrandr,
   wayland,
+  mold,
 
   # Both platforms
   shaderc,
@@ -69,13 +70,11 @@ rustPlatform.buildRustPackage {
 
     # Fix assets path
     substituteAllInPlace common/assets/src/lib.rs
-
-    # Do not use mold, it produces broken binaries
-    substituteInPlace .cargo/config.toml --replace-fail mold gold
   '';
 
   nativeBuildInputs = [
     pkg-config
+    mold
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     autoPatchelfHook
