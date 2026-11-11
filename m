From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] stellar-core: fix build with GCC 16
Date: Wed, 11 Nov 2026 09:14:46 +0000
Message-ID: <586630.patch.1c363aef9eb3@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/1c363aef9eb32e2bb26014b75bd7a6903ee6a959
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT-6 Astra
(cherry picked from commit d18e03fd11e73ae3b21201db4df2e0eb72c9c489)
---
 pkgs/by-name/st/stellar-core/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stellar-core/package.nix b/pkgs/by-name/st/stellar-core/package.nix
index 85c745473688..cd0b65bec887 100644
--- a/pkgs/by-name/st/stellar-core/package.nix
+++ b/pkgs/by-name/st/stellar-core/package.nix
@@ -106,11 +106,21 @@ stdenv.mkDerivation (finalAttrs: {
       '';
     };
 
-  # ethnum <= 1.5.2 fails on rustc 1.97+ (TryFromIntError is no longer ZST).
-  # Protocols p21-p26 pin ethnum 1.5.0 in Cargo.lock / dep-tree expects, so keep
-  # that version and apply the upstream 1.5.3 source fix in the vendored crate.
-  # https://github.com/nlordell/ethnum-rs/pull/58
   postPatch = ''
+    # Include integer types explicitly instead of relying on transitive standard
+    # library includes, some of which were removed in GCC 16.
+    substituteInPlace \
+      lib/libmedida/src/medida/stats/snapshot.h \
+      src/invariant/test/InvariantTestUtils.h \
+      src/util/xdrquery/XDRQueryEval.h \
+      --replace-fail '#include <memory>' $'#include <cstdint>\n#include <memory>'
+    substituteInPlace src/util/DebugMetaUtils.h \
+      --replace-fail '#include <filesystem>' $'#include <cstdint>\n#include <filesystem>'
+
+    # ethnum <= 1.5.2 fails on rustc 1.97+ (TryFromIntError is no longer ZST).
+    # Protocols p21-p26 pin ethnum 1.5.0 in Cargo.lock / dep-tree expects, so keep
+    # that version and apply the upstream 1.5.3 source fix in the vendored crate.
+    # https://github.com/nlordell/ethnum-rs/pull/58
     shopt -s nullglob
     for crate in "$cargoDepsCopy"/source-registry-*/ethnum-1.5.0; do
       patch -p1 -d "$crate" < ${
