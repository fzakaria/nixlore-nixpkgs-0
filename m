From: "Picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ario: fix build with gettext 0.25
Date: Fri, 18 Jul 2025 14:23:48 +0000
Message-ID: <426400.patch.d7109b695821@nixpkgs.nixlore.dev>
In-Reply-To: <426400@nixpkgs.nixlore.dev>
References: <426400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426400/commits/d7109b695821744ccfa215701a13e71b245e8de9
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ario/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ar/ario/package.nix b/pkgs/by-name/ar/ario/package.nix
index f53ba3356b75..63de04284726 100644
--- a/pkgs/by-name/ar/ario/package.nix
+++ b/pkgs/by-name/ar/ario/package.nix
@@ -45,6 +45,10 @@ stdenv.mkDerivation rec {
     taglib
   ];
 
+  preAutoreconf = ''
+    gettextize --force --copy
+  '';
+
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     for file in $out/lib/ario/plugins/*.dylib; do
       ln -s $file $out/lib/ario/plugins/$(basename $file .dylib).so
