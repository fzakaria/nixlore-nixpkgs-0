From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] doc/rl-2511: note removal of llvmPackages from haskell.packages.*
Date: Thu, 11 Sep 2025 17:07:03 +0000
Message-ID: <442100.patch.94e739e533ed@nixpkgs.nixlore.dev>
In-Reply-To: <442100@nixpkgs.nixlore.dev>
References: <442100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442100/commits/94e739e533ed3fcd2d3a95b8b1501771c21402a9
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be the only observable breakage from #441101 /
921f5db2989cb95dc5b24bb75fb74f7b7f54e535.
---
 doc/release-notes/rl-2511.section.md | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 119baa4d1837..494193a145f3 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -34,6 +34,12 @@
   The latter was probably broken anyway.
   If there is interest in restoring support for these architectures, it should be possible to cross‐compile a bootstrap GHC binary.
 
+- `haskellPackages` and the package sets under `haskell.packages` no longer expose an `llvmPackages` attribute,
+  though it can still be accessed via `ghc.llvmPackages` (from the same package set).
+  Haskell packages usually only need to depend on an LLVM version matching GHC if they force the use the LLVM
+  backend even if NCG is available. In this case, it is best to use the `forceLlvmCodegenBackend` helper.
+  In all other cases, like linking against `libLLVM`, Haskell packages should use the appropriate version of `llvmPackages` from `pkgs`.
+
 - `base16-builder` node package has been removed due to lack of upstream maintenance.
 
 - `python3Packages.bjoern` has been removed, as the upstream is unmaintained and it depends on a 14-year-old version of http-parser with numerous vulnerabilities.
