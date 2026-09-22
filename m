From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mkvtoolnix-cli: fix build
Date: Tue, 22 Sep 2026 14:10:16 +0000
Message-ID: <565863.patch.b320d4516415@nixpkgs.nixlore.dev>
In-Reply-To: <565863@nixpkgs.nixlore.dev>
References: <565863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565863/commits/b320d451641544f1fbb1655c63d64e2a23088991
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 55dc0d634c4d66611c5243900155a375cf15006d)
---
 pkgs/by-name/mk/mkvtoolnix/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mk/mkvtoolnix/package.nix b/pkgs/by-name/mk/mkvtoolnix/package.nix
index 229479be51de..2419af49df28 100644
--- a/pkgs/by-name/mk/mkvtoolnix/package.nix
+++ b/pkgs/by-name/mk/mkvtoolnix/package.nix
@@ -98,10 +98,13 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals withGUI [ cmark ]
   ++ optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ];
 
-  # autoupdate is not needed but it silences a ton of pointless warnings
   postPatch = ''
+    # autoupdate is not needed but it silences a ton of pointless warnings
     patchShebangs . > /dev/null
     autoupdate configure.ac ac/*.m4
+
+    # fix unit tests with GUI disabled
+    sed -i '5i$gtest_apps.delete("gui") if !$build_mkvtoolnix_gui' rake.d/gtest.rb
   '';
 
   configureFlags = [
