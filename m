From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veloren: use system zstd and sqlite
Date: Sun, 08 Nov 2026 21:38:31 +0000
Message-ID: <585129.patch.1c99bf55b720@nixpkgs.nixlore.dev>
In-Reply-To: <585129@nixpkgs.nixlore.dev>
References: <585129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585129/commits/1c99bf55b720d1429eb21eb6339d9c8c10ea43b6
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veloren/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
index 209cd7ff9ab2..5bd1c79625a6 100644
--- a/pkgs/by-name/ve/veloren/package.nix
+++ b/pkgs/by-name/ve/veloren/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitLab,
   pkg-config,
   stdenv,
+  zstd,
+  sqlite,
 
   # Linux-only
   vulkan-loader,
@@ -84,6 +86,8 @@ rustPlatform.buildRustPackage {
 
   buildInputs = [
     shaderc
+    zstd
+    sqlite
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
