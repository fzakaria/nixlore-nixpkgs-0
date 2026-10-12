From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/48] flatpak: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:18 +0000
Message-ID: <573073.patch.5721fe3f70e1@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/5721fe3f70e17dacc2f844d6294331d164b89a1d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 1aed7d57a3aa..1c1332fdadcc 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -183,7 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
   depsBuildBuild = [ pkg-config ];
 
   nativeBuildInputs = [
-    (python3.pythonOnBuildForHost.withPackages (p: [ p.pyparsing ]))
+    (python3.withPackages (p: [ p.pyparsing ]))
     bison
     glib
     meson
