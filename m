From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stellar-core: fix build with GCC 16
Date: Sat, 03 Oct 2026 19:56:01 +0000
Message-ID: <569947.patch.d18e03fd11e7@nixpkgs.nixlore.dev>
In-Reply-To: <569947@nixpkgs.nixlore.dev>
References: <569947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569947/commits/d18e03fd11e73ae3b21201db4df2e0eb72c9c489
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT-6 Astra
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
