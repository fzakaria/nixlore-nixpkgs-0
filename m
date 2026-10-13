From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.ICU: use a linker script on Linux instead of a dummy .so
Date: Tue, 13 Oct 2026 01:41:18 +0000
Message-ID: <573445.patch.35c402766085@nixpkgs.nixlore.dev>
In-Reply-To: <573445@nixpkgs.nixlore.dev>
References: <573445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573445/commits/35c402766085eb4243d2b1fb379771d85abf3913
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/by-name/ic/ICU/package.nix          | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/ic/ICU/package.nix b/pkgs/os-specific/darwin/by-name/ic/ICU/package.nix
index 80c8fe633e16..ecd337708c72 100644
--- a/pkgs/os-specific/darwin/by-name/ic/ICU/package.nix
+++ b/pkgs/os-specific/darwin/by-name/ic/ICU/package.nix
@@ -195,14 +195,16 @@ let
                 ln -s libicucore.A.dylib "$out/lib/libicucore.dylib"
               ''
               + lib.optionalString stdenv.hostPlatform.isLinux ''
-                ${stdenv.cc.targetPrefix}cc -shared \
-                  -L "$out/lib" \
-                  -Wl,--no-as-needed \
-                  -licuuc \
-                  -licudata \
-                  -licui18n \
-                  -licuio \
-                  -o "$out/lib/libicucore.so.A"
+                cat <<EOF > "$out/lib/libicucore.so.A"
+                INPUT(
+                  AS_NEEDED (
+                    $out/lib/libicuuc.so
+                    $out/lib/libicudata.so
+                    $out/lib/libicui18n.so
+                    $out/lib/libicuio.so
+                  )
+                )
+                EOF
                 ln -s libicucore.so.A "$out/lib/libicucore.so"
               ''
             )
