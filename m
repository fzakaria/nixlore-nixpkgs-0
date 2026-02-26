From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supertux: fix build with boost 1.89
Date: Thu, 26 Feb 2026 03:06:16 +0000
Message-ID: <494224.patch.b236e34e5130@nixpkgs.nixlore.dev>
In-Reply-To: <494224@nixpkgs.nixlore.dev>
References: <494224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494224/commits/b236e34e513003271e80749c66c5e92ae7040465
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supertux/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/su/supertux/package.nix b/pkgs/by-name/su/supertux/package.nix
index ad73a29dfeca..49d2eee58529 100644
--- a/pkgs/by-name/su/supertux/package.nix
+++ b/pkgs/by-name/su/supertux/package.nix
@@ -55,6 +55,10 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace external/discord-sdk/CMakeLists.txt --replace-fail \
       'cmake_minimum_required (VERSION 3.2.0)' \
       'cmake_minimum_required (VERSION 4.0)'
+    # Fix build with boost 1.89.
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'find_package(Boost REQUIRED COMPONENTS filesystem system date_time locale)' \
+      'find_package(Boost REQUIRED COMPONENTS filesystem date_time locale)'
   '';
 
   nativeBuildInputs = [
