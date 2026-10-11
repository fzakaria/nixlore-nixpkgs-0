From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etterna: fix build with GCC 16
Date: Sun, 11 Oct 2026 19:56:17 +0000
Message-ID: <572936.patch.b4f8207581ca@nixpkgs.nixlore.dev>
In-Reply-To: <572936@nixpkgs.nixlore.dev>
References: <572936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572936/commits/b4f8207581ca0f6d5090858292e6f0342a35e283
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several sources (and the vendored SQLiteCpp) use uint32_t etc. without
including <cstdint>, which is no longer included transitively with
GCC 16. Upstream fixed this in 0.75.0, but updating would require
rebasing the local replays-dir patch.

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/et/etterna/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
index 51d23d0abc1d..63b841835ea5 100644
--- a/pkgs/by-name/et/etterna/package.nix
+++ b/pkgs/by-name/et/etterna/package.nix
@@ -106,7 +106,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  cmakeFlags = [ "-D WITH_CRASHPAD=OFF" ];
+  cmakeFlags = [
+    "-D WITH_CRASHPAD=OFF"
+    # Several sources use uint32_t etc. without including <cstdint>, which is no longer
+    # included transitively with GCC 16. Fixed upstream in 0.75.0.
+    "-DCMAKE_CXX_FLAGS=-includecstdint"
+  ];
 
   meta = {
     description = "Advanced cross-platform rhythm game focused on keyboard play";
