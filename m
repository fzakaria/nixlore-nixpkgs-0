From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phytool: fix build with GCC 16 and restrict to linux
Date: Tue, 10 Nov 2026 08:16:39 +0000
Message-ID: <585990.patch.d937c6e4eddb@nixpkgs.nixlore.dev>
In-Reply-To: <585990@nixpkgs.nixlore.dev>
References: <585990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585990/commits/d937c6e4eddbe93e224381a5658c9f8a1ae25930
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phytool/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ph/phytool/package.nix b/pkgs/by-name/ph/phytool/package.nix
index 9a19b0fa398c..7a8cf67888dc 100644
--- a/pkgs/by-name/ph/phytool/package.nix
+++ b/pkgs/by-name/ph/phytool/package.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation {
     hash = "sha256-8e2DVjG/2CtJ/+FLzMa1VKajJZfFqjD54XQAMY+0q3U=";
   };
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-variable";
+
   makeFlags = [
     "PREFIX=$(out)"
   ];
@@ -31,5 +33,6 @@ stdenv.mkDerivation {
     changelog = "https://github.com/wkz/phytool/releases";
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.connorbaker ];
+    platforms = lib.platforms.linux;
   };
 }
