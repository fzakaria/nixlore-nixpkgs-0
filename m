From: "Michael Wang" <michael_wzq@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencolorio: fix i686 build
Date: Tue, 30 Jun 2026 06:15:43 +0000
Message-ID: <536904.patch.60d2b77df53a@nixpkgs.nixlore.dev>
In-Reply-To: <536904@nixpkgs.nixlore.dev>
References: <536904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536904/commits/60d2b77df53a23ece8b02b959d18b387348002b1
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencolorio/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencolorio/package.nix b/pkgs/by-name/op/opencolorio/package.nix
index 64c6ef1defee..e35232c2cb3a 100644
--- a/pkgs/by-name/op/opencolorio/package.nix
+++ b/pkgs/by-name/op/opencolorio/package.nix
@@ -68,7 +68,9 @@ stdenv.mkDerivation rec {
 
   # Gcc blindly tries to optimize all float operations instead of just marked ones.
   # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122304
-  env.CXXFLAGS = "-ffp-contract=on";
+  env.CXXFLAGS = lib.concatStringsSep " " (
+    [ "-ffp-contract=on" ] ++ lib.optional stdenv.hostPlatform.isi686 "-mfpmath=sse -msse2"
+  );
   cmakeFlags = [
     "-DOCIO_INSTALL_EXT_PACKAGES=NONE"
     "-DOCIO_USE_SSE2NEON=OFF"
