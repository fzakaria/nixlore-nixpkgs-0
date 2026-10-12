From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/48] mupdf: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:28 +0000
Message-ID: <573073.patch.d01e6bed1fed@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/d01e6bed1feda9f8140b77413fa7e9826fd67e4a
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mupdf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index 3fa91223ddb6..c085c60934e0 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -122,7 +122,7 @@ stdenv.mkDerivation rec {
   ++ lib.optional (enableGL || enableX11) copyDesktopItems
   ++ lib.optional (stdenv.hostPlatform.isDarwin && (enableGL || enableX11)) desktopToDarwinBundle
   ++ lib.optionals (enableCxx || enablePython) [
-    (python3.pythonOnBuildForHost.withPackages (ps: [
+    (python3.withPackages (ps: [
       ps.setuptools
       ps.clang
       ps.pipcl
