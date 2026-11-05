From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: don't promise that CGO_ENABLED=0 results in a static output
Date: Thu, 05 Nov 2026 01:06:38 +0000
Message-ID: <583416.patch.e01f92b21730@nixpkgs.nixlore.dev>
In-Reply-To: <583416@nixpkgs.nixlore.dev>
References: <583416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583416/commits/e01f92b21730343b85cf1c3a941384d91dcfc87f
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/go.section.md | 5 ++++-
 doc/release-notes/rl-2705.section.md   | 4 ++++
 2 files changed, 8 insertions(+), 1 deletion(-)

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
index f3f279c07725..ed080761b0ab 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -46,6 +46,10 @@
 - `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
   The `extraWrapProgramArgs` argument now expects a list rather than a string.
 
+- In `buildGoModule`, setting `CGO_ENABLED = 0` no longer necessarily implies that the output binary will be
+  statically linked and loaded. Making this change allows us to apply further security hardening by default.
+  If static outputs are necessary, use `pkgsStatic` instead, which will disable the incompatible hardening.
+
 - `hpx` has been updated from 1.11.0 to 2.0.0. C++20 is now required, `tag_invoke` customization has been removed, and HPX's senders/receivers implementation has been replaced by [stdexec](https://github.com/NVIDIA/stdexec). See the [upstream release notes](https://docs.hpx.dev/latest/html/releases/whats_new_2_0_0.html).
 
 - `egglog` has been updated from 0.4.0 to 3.0.0, with breaking language changes. See the [upstream changelog](https://github.com/egraphs-good/egglog/blob/v3.0.0/CHANGELOG.md).
