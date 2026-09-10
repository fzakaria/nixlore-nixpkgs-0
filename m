From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhwy: fix CMake config
Date: Thu, 10 Sep 2026 19:09:14 +0000
Message-ID: <561975.patch.10dec0a250a2@nixpkgs.nixlore.dev>
In-Reply-To: <561975@nixpkgs.nixlore.dev>
References: <561975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561975/commits/10dec0a250a26030f4e49b36fe5162de93daffdb
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhwy/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libhwy/package.nix b/pkgs/by-name/li/libhwy/package.nix
index b507bebd61ec..c458e1092ee8 100644
--- a/pkgs/by-name/li/libhwy/package.nix
+++ b/pkgs/by-name/li/libhwy/package.nix
@@ -82,6 +82,11 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 hwy/tests/*.h -t $out/include/hwy/tests/
   '';
 
+  postFixup = ''
+    substituteInPlace $dev/lib/cmake/hwy/hwy-config-release.cmake \
+      --replace-fail "\''${_IMPORT_PREFIX}/lib" "$out/lib"
+  '';
+
   # hydra's darwin machines run into https://github.com/libjxl/libjxl/issues/408
   doCheck = !stdenv.hostPlatform.isDarwin;
 
