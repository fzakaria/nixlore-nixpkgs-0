From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch-bare: 1.21.0 -> 1.22.2
Date: Wed, 26 Nov 2025 16:56:29 +0000
Message-ID: <465303.patch.5187a9882a2e@nixpkgs.nixlore.dev>
In-Reply-To: <465303@nixpkgs.nixlore.dev>
References: <465303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465303/commits/5187a9882a2ebc2131593d7a1001a2392ad4cc00
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-bare/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index c694bc431aa2..fc4f1e9f3ecf 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -59,12 +59,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "retroarch-bare";
-  version = "1.21.0";
+  version = "1.22.2";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "RetroArch";
-    hash = "sha256-OewUmnYpRByOgTi42G2reoaSuwxyPGHwP0+Uts/pg54=";
+    hash = "sha256-+3jgoh6OVbPzW5/nCvpB1CRgkMTBxLkYMm6UV16/cfU=";
     rev = "v${version}";
   };
 
@@ -119,7 +119,8 @@ stdenv.mkDerivation rec {
     "--disable-builtinmbedtls"
     "--enable-systemmbedtls"
     "--disable-builtinzlib"
-    "--disable-builtinflac"
+    # https://github.com/libretro/RetroArch/issues/18370
+    # "--disable-builtinflac"
     "--disable-update_assets"
     "--disable-update_core_info"
   ]
