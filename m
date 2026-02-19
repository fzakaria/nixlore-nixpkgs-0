From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rkdeveloptool: move CPPFLAGS into env for structuredAttrs
Date: Thu, 19 Feb 2026 18:46:53 +0000
Message-ID: <492209.patch.b143dd9c69a0@nixpkgs.nixlore.dev>
In-Reply-To: <492209@nixpkgs.nixlore.dev>
References: <492209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492209/commits/b143dd9c69a07675501b9eb6e7f20c6e09502f9c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rk/rkdeveloptool/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rk/rkdeveloptool/package.nix b/pkgs/by-name/rk/rkdeveloptool/package.nix
index 2439b6136eb3..1799adfc7b29 100644
--- a/pkgs/by-name/rk/rkdeveloptool/package.nix
+++ b/pkgs/by-name/rk/rkdeveloptool/package.nix
@@ -26,9 +26,10 @@ stdenv.mkDerivation {
   buildInputs = [ libusb1 ];
 
   # main.cpp:1568:36: error: '%s' directive output may be truncated writing up to 557 bytes into a region of size 5
-  CPPFLAGS =
+  env.CPPFLAGS = toString (
     lib.optionals stdenv.cc.isGNU [ "-Wno-error=format-truncation" ]
-    ++ lib.optionals stdenv.isDarwin [ "-Wno-error=vla-cxx-extension" ];
+    ++ lib.optionals stdenv.isDarwin [ "-Wno-error=vla-cxx-extension" ]
+  );
 
   meta = {
     homepage = "https://github.com/rockchip-linux/rkdeveloptool";
