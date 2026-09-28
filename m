From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] documentation: Document the compound license operators
Date: Mon, 28 Sep 2026 23:14:04 +0000
Message-ID: <568049.patch.fd3888507470@nixpkgs.nixlore.dev>
In-Reply-To: <568049@nixpkgs.nixlore.dev>
References: <568049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568049/commits/fd3888507470323cfdf4b29799bd952ae9ff14d3
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/redirects.json         | 18 +++++++++++
 doc/stdenv/meta.chapter.md | 66 +++++++++++++++++++++++++++++++++++---
 2 files changed, 79 insertions(+), 5 deletions(-)

diff --git a/doc/redirects.json b/doc/redirects.json
index e0a41037217d..198b530e723a 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -1738,6 +1738,24 @@
   "sec-meta-license": [
     "index.html#sec-meta-license"
   ],
+  "sec-meta-license-multiple": [
+    "index.html#sec-meta-license-multiple"
+  ],
+  "lib.licenses.OR": [
+    "index.html#lib.licenses.OR"
+  ],
+  "lib.licenses.AND": [
+    "index.html#lib.licenses.AND"
+  ],
+  "lib.licenses.WITH": [
+    "index.html#lib.licenses.WITH"
+  ],
+  "lib.licenses.PLUS": [
+    "index.html#lib.licenses.PLUS"
+  ],
+  "sec-meta-license-generic": [
+    "index.html#sec-meta-license-generic"
+  ],
   "lib.licenses.free-free": [
     "index.html#lib.licenses.free-free"
   ],
diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index f11ee16a5151..b14fb13267a9 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -86,6 +86,7 @@ The following are all valid examples:
   - This applies when the package directly incorporates code under another license.
 
 These compound licenses may also be combined within each other: `with lib.licenses; AND [ (OR [ mit asl20 ]) gpl3Plus ]`.
+See [Multiple Licenses](#sec-meta-license-multiple) for the full set of license operators.
 
 The list of valid licenses is defined in [`nixpkgs/lib/licenses/licenses.nix`](https://github.com/NixOS/nixpkgs/blob/master/lib/licenses/licenses.nix).
 See [Licenses](#sec-meta-license) for additional generic values.
@@ -227,23 +228,76 @@ If this list is not empty, the package is marked as "insecure", meaning that it
 
 When available, use a value from `lib.licenses` defined in [`nixpkgs/lib/licenses/licenses.nix`](https://github.com/NixOS/nixpkgs/blob/master/lib/licenses/licenses.nix).
 Otherwise, a custom license can be defined using `lib.licenses.mkLicense`.
-These generic options are also available:
 
-### `lib.licenses.free`, `"free"` {#lib.licenses.free-free}
+### Multiple Licenses {#sec-meta-license-multiple}
+
+If the package is covered under multiple licenses, use license operators to produce compound licenses.
+These operators model the structure of SPDX license expressions, and their semantics are defined in the [SPDX specification][spdx-spec].
+
+#### `lib.licenses.OR [ ... ]` {#lib.licenses.OR}
+
+If the user is able to choose between two or more licenses, use `OR`.
+
+```nix
+# Apache-2.0 OR MIT
+lib.licenses.OR [
+  lib.licenses.asl20
+  lib.licenses.mit
+]
+```
+
+#### `lib.licenses.AND [ ... ]` {#lib.licenses.AND}
+
+If the user must simultaneously abide by the rules of two or more licenses, use `AND`.
+
+```nix
+# GPL-2.0-only AND CC-BY-3.0
+lib.licenses.AND [
+  lib.licenses.gpl2Only
+  lib.licenses.cc-by-30
+]
+```
+
+#### `lib.licenses.WITH license exception` {#lib.licenses.WITH}
+
+If the license text is modified from the original, use `WITH`.
+Common license exceptions are included in `lib.licenses`.
+
+```nix
+# Apache-2.0 WITH LLVM-exception
+lib.licenses.WITH lib.licenses.asl20 lib.licenses.llvm-exception
+```
+
+#### `lib.licenses.PLUS license` {#lib.licenses.PLUS}
+
+If the content is licensed under the current version of the license or any later version, use `PLUS`.
+For GPL licenses, do not use the PLUS operator.
+Instead use the "-or-later" license (ex. `GPL-3.0-or-later`, `lib.licenses.gpl3Plus`).
+
+```nix
+# CDDL-1.0+
+lib.licenses.PLUS lib.licenses.cddl
+```
+
+### Generic Licenses {#sec-meta-license-generic}
+
+Although it’s typically better to indicate the specific license, the following generic options are also available.
+
+#### `lib.licenses.free`, `"free"` {#lib.licenses.free-free}
 
 Catch-all for free software licenses not listed above.
 
-### `lib.licenses.unfreeRedistributable`, `"unfree-redistributable"` {#lib.licenses.unfreeredistributable-unfree-redistributable}
+#### `lib.licenses.unfreeRedistributable`, `"unfree-redistributable"` {#lib.licenses.unfreeredistributable-unfree-redistributable}
 
 Unfree package that can be redistributed in binary form. That is, it’s legal to redistribute the *output* of the derivation. This means that the package can be included in the Nixpkgs channel.
 
 Sometimes proprietary software can only be redistributed unmodified. Make sure the builder doesn’t actually modify the original binaries; otherwise we’re breaking the license. For instance, the NVIDIA X11 drivers can be redistributed unmodified, but our builder applies `patchelf` to make them work. Thus, its license is `"unfree"` and it cannot be included in the Nixpkgs channel.
 
-### `lib.licenses.unfree`, `"unfree"` {#lib.licenses.unfree-unfree}
+#### `lib.licenses.unfree`, `"unfree"` {#lib.licenses.unfree-unfree}
 
 Unfree package that cannot be redistributed. You can build it yourself, but you cannot redistribute the output of the derivation. Thus it cannot be included in the Nixpkgs channel.
 
-### `lib.licenses.unfreeRedistributableFirmware`, `"unfree-redistributable-firmware"` {#lib.licenses.unfreeredistributablefirmware-unfree-redistributable-firmware}
+#### `lib.licenses.unfreeRedistributableFirmware`, `"unfree-redistributable-firmware"` {#lib.licenses.unfreeredistributablefirmware-unfree-redistributable-firmware}
 
 This package supplies unfree, redistributable firmware. This is a separate value from `unfree-redistributable` because not everybody cares whether firmware is free.
 
@@ -378,3 +432,5 @@ It provides an interface for additional identifiers of `mkDerivation.src` or for
 
 Additional identifiers are generally not recommended, as they might cause maintenance overhead or diverge.
 For example, a source distribution `pkg:github` may be hard to keep correctly aligned with the corresponding binary distribution `pkg:pypi`.
+
+[spdx-spec]: https://spdx.github.io/spdx-spec/v3.0.1/annexes/spdx-license-expressions/
