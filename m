From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libvpx: use tag, use --replace-fail
Date: Thu, 26 Nov 2026 10:18:04 +0000
Message-ID: <593539.patch.c631a2f50bf1@nixpkgs.nixlore.dev>
In-Reply-To: <593539@nixpkgs.nixlore.dev>
References: <593539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593539/commits/c631a2f50bf19a68f4bd539989ac51ba8600a2f1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove replacement that didn't match anything anymore.
---
 pkgs/by-name/li/libvpx/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libvpx/package.nix b/pkgs/by-name/li/libvpx/package.nix
index 93a4a5230b16..f0bb4b319bfc 100644
--- a/pkgs/by-name/li/libvpx/package.nix
+++ b/pkgs/by-name/li/libvpx/package.nix
@@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "webmproject";
     repo = "libvpx";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-1PBeHQSgBf5nT/IDL36VWBqiWLSHz/1XGM41gy49DsY=";
   };
 
@@ -156,9 +156,8 @@ stdenv.mkDerivation (finalAttrs: {
     # When cross-compiling (for aarch64-multiplatform), the compiler errors out on these flags.
     # Since they're 'just' warnings, it's fine to just remove them.
     substituteInPlace configure \
-      --replace "check_add_cflags -Wparentheses-equality" "" \
-      --replace "check_add_cflags -Wunreachable-code-loop-increment" "" \
-      --replace "check_cflags -Wshorten-64-to-32 && add_cflags_only -Wshorten-64-to-32" ""
+      --replace-fail "check_add_cflags -Wparentheses-equality" "" \
+      --replace-fail "check_cflags -Wshorten-64-to-32 && add_cflags_only -Wshorten-64-to-32" ""
   '';
 
   outputs = [
