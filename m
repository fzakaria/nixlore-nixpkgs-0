From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openroad: remove unnecessary include patch
Date: Sat, 21 Feb 2026 09:46:15 +0000
Message-ID: <492713.patch.08a413c39ecd@nixpkgs.nixlore.dev>
In-Reply-To: <492713@nixpkgs.nixlore.dev>
References: <492713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492713/commits/08a413c39ecd63c7531edc90477a37b31c3c6dd6
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch provided looks like it is some leftover from some
earlier version.
Both files mentiond have already the `<cstdint>` header included.

Signed-off-by: Henner Zeller <h.zeller@acm.org>
---
 pkgs/by-name/op/openroad/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
index 84ef0b8b61cf..b88c2cb3a5fb 100644
--- a/pkgs/by-name/op/openroad/package.nix
+++ b/pkgs/by-name/op/openroad/package.nix
@@ -97,11 +97,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs etc/
-
-    # C++20 Fixes
-    sed -e '39i #include <cstdint>' -i src/gpl/src/placerBase.h
-    sed -e '37i #include <cstdint>' -i src/gpl/src/routeBase.h
   ''
+
   # Disable failing PSM tests on aarch64
   + lib.optionalString stdenv.hostPlatform.isAarch64 ''
     if [ -f src/psm/test/CMakeLists.txt ]; then
