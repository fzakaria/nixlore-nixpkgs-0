From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sv-lang_10: fix build against fmt 12
Date: Wed, 12 Aug 2026 14:26:53 +0000
Message-ID: <551902.patch.f09b40a23f06@nixpkgs.nixlore.dev>
In-Reply-To: <551902@nixpkgs.nixlore.dev>
References: <551902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551902/commits/f09b40a23f0652c8edb634112957d5f54a54f225
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fmt 12 moved fmt::format's declaration out of the lightweight
fmt/core.h into fmt/format.h, breaking every file here that used
fmt::format while only including fmt/core.h ('format' is not a member
of 'fmt'). format.h is a strict superset of core.h, so replacing the
include is safe everywhere it's used.

Upstream slang already carries this exact fix for the newer sv-lang
(11.0) package, applied for the same reason in commit
5a898b4b9225d281902fcd59fe4732b1561677d2. nixpkgs pins sv-lang_10
(10.0) specifically for circt's firtool-1.147.0, predating that fix
and unable to just take the 11.0 package instead, so backport it here.

Verified: `nix build .#circt` succeeds (previously failed evaluating
sv-lang_10's checkPhase compile step); `firtool --version` reports
1.147.0 as expected.

Nit: keep the fmt-fix comment out of the embedded shell script text by
splitting postPatch into two concatenated '' strings, one per distinct
patch operation.

Assisted-by: Claude Code (Claude Sonnet 5)
---
 pkgs/by-name/sv/sv-lang_10/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sv/sv-lang_10/package.nix b/pkgs/by-name/sv/sv-lang_10/package.nix
index ada0d78531bf..48181af62c10 100644
--- a/pkgs/by-name/sv/sv-lang_10/package.nix
+++ b/pkgs/by-name/sv/sv-lang_10/package.nix
@@ -35,6 +35,15 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace external/CMakeLists.txt --replace-fail \
       'set(mimalloc_min_version "2.2")' \
       'set(mimalloc_min_version "${lib.versions.majorMinor mimalloc.version}")'
+  ''
+  # fmt 12 moved fmt::format's declaration out of the lightweight
+  # fmt/core.h into fmt/format.h (format.h is a strict superset, so this
+  # is safe everywhere it's used). Same fix as upstream slang applied for
+  # 11.0 (commit 5a898b4b9225d281902fcd59fe4732b1561677d2), backported here
+  # since nixpkgs pins slang 10.0 specifically for circt.
+  + ''
+    grep -rl '#include <fmt/core.h>' --include='*.h' --include='*.cpp' . | \
+      xargs sed -i 's|#include <fmt/core.h>|#include <fmt/format.h>|'
   '';
 
   cmakeFlags = [
