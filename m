From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: don't promise that CGO_ENABLED=0 results in a static output
Date: Thu, 05 Nov 2026 01:06:38 +0000
Message-ID: <583416.patch.8783a3d7797d@nixpkgs.nixlore.dev>
In-Reply-To: <583416@nixpkgs.nixlore.dev>
References: <583416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583416/commits/8783a3d7797d0186b8a67ae1359602ced1d5b6da
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/go.section.md | 5 ++++-
 doc/release-notes/rl-2705.section.md   | 4 +++-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
index 565884597553..2ff452aaacad 100644
--- a/doc/languages-frameworks/go.section.md
+++ b/doc/languages-frameworks/go.section.md
@@ -256,7 +256,7 @@ The Go build can be further tweaked by setting environment variables via the `en
 ### `env.CGO_ENABLED` {#var-go-CGO_ENABLED}
 
 When set to `0`, the [cgo](https://pkg.go.dev/cmd/cgo) command is disabled. As a consequence, the build
-program can't link against C libraries anymore, and the resulting binary is statically linked.
+program can't link against C libraries anymore.
 
 When building with CGO enabled, Go will likely link some packages from the Go standard library against C libraries,
 even when the target code does not explicitly call into C dependencies. With `env.CGO_ENABLED = 0;`, Go
@@ -265,6 +265,9 @@ will always use the Go native implementation of these internal packages. For ref
 Notice that the decision whether these packages should use native Go implementation or not can also be controlled
 on a per package level using build tags (`tags`). In case CGO is disabled, these tags have no additional effect.
 
+Disabling CGO doesn't necessarily result in a static output.
+If this is required, use `pkgsStatic` instead, with or without CGO.
+
 When a Go program depends on C libraries, place those dependencies in `buildInputs`:
 
 ```nix
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 726bae1b482c..ff6ae46e1c99 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -9,7 +9,9 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- In `buildGoModule`, setting `CGO_ENABLED = 0` no longer necessarily implies that the output binary will be
+  statically linked and loaded. Making this change allows us to apply further security hardening by default.
+  If static outputs are necessary, use `pkgsStatic` instead, which will disable the incompatible hardening.
 
 ## Other Notable Changes {#sec-nixpkgs-release-27.05-notable-changes}
 
