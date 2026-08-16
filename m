From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sv-lang_10: use substituteInPlace for the fmt 12 include fix
Date: Sun, 16 Aug 2026 09:40:15 +0000
Message-ID: <553267.patch.e9ced6e051e7@nixpkgs.nixlore.dev>
In-Reply-To: <553267@nixpkgs.nixlore.dev>
References: <553267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553267/commits/e9ced6e051e70060387578ad538ab2684bf94200
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/sv-lang_10/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sv/sv-lang_10/package.nix b/pkgs/by-name/sv/sv-lang_10/package.nix
index 32af50ad3315..a39776877f13 100644
--- a/pkgs/by-name/sv/sv-lang_10/package.nix
+++ b/pkgs/by-name/sv/sv-lang_10/package.nix
@@ -36,14 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
       'set(mimalloc_min_version "2.2")' \
       'set(mimalloc_min_version "${lib.versions.majorMinor mimalloc.version}")'
   ''
-  # fmt 12 moved fmt::format's declaration out of the lightweight
-  # fmt/core.h into fmt/format.h (format.h is a strict superset, so this
-  # is safe everywhere it's used). Same fix as upstream slang applied for
-  # 11.0 (commit 5a898b4b9225d281902fcd59fe4732b1561677d2), backported here
-  # since nixpkgs pins slang 10.0 specifically for circt.
+  # fmt 12 moved fmt::format out of fmt/core.h into fmt/format.h
   + ''
-    grep -rl '#include <fmt/core.h>' --include='*.h' --include='*.cpp' . | \
-      xargs sed -i 's|#include <fmt/core.h>|#include <fmt/format.h>|'
+    substituteInPlace $(grep -rl '#include <fmt/core.h>' --include='*.cpp' --include='*.h' .) \
+      --replace-fail '#include <fmt/core.h>' '#include <fmt/format.h>'
   '';
 
   cmakeFlags = [
