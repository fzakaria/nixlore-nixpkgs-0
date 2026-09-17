From: "Lawrence Lin" <8616+linyiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sasso: init at 0.15.0
Date: Thu, 17 Sep 2026 22:19:14 +0000
Message-ID: <564362.patch.068028bbcb00@nixpkgs.nixlore.dev>
In-Reply-To: <564362@nixpkgs.nixlore.dev>
References: <564362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564362/commits/068028bbcb0093a90c217fd09a488adfd3fdb15e
X-GitHub-Login: linyiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A pure-Rust SCSS to CSS compiler with a dart-sass-compatible command line
and no runtime dependencies: no libsass, no Dart VM, no native add-ons.

Two packaging notes:

* the full `cargo test` suite runs in the build rather than a bare
  compile. The suite needs no network — `tests/parity.rs` shells out to
  dart-sass only under `SASSO_PARITY=1` and returns early otherwise — so
  the sandbox is the environment it is already written for. The benchmark
  target is left out: timing anything inside a build sandbox measures the
  builder, not the code.

* upstream also ships its own flake, which builds the tree it lives in
  and takes its dependency hashes from `Cargo.lock`. This copy is the
  shape nixpkgs update tooling knows how to rewrite — `fetchFromGitHub`
  at the tag, a literal version, one `cargoHash`, `nix-update-script` —
  and the two are kept in step on the judgement calls (the license pair,
  the check story, `meta`).

Licensed MIT OR Apache-2.0.

Assisted-by: Claude Code with Claude Opus 5 (claude-opus-5)
---
 pkgs/by-name/sa/sasso/package.nix | 107 ++++++++++++++++++++++++++++++
 1 file changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/sa/sasso/package.nix

diff --git a/pkgs/by-name/sa/sasso/package.nix b/pkgs/by-name/sa/sasso/package.nix
new file mode 100644
index 000000000000..3ed8e38cdccd
--- /dev/null
+++ b/pkgs/by-name/sa/sasso/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  runCommand,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sasso";
+  version = "0.15.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "momiji-rs";
+    repo = "sasso";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-usQ8UxtnsknMdSwO2J9HKAxQafHziuJM3hbA3wbfJxg=";
+  };
+
+  cargoHash = "sha256-FcUPy8TAby4yeo3J6h4Nic/cidMMOzXa6kcv9VgLCl4=";
+
+  # The sandbox has no network, which is what the test suite is already written
+  # for: `tests/parity.rs` shells out to dart-sass only under `SASSO_PARITY=1`
+  # and returns early otherwise. So the full suite runs here rather than only a
+  # compile. The benchmark target is left out — timing anything inside a build
+  # sandbox measures the builder, not the code.
+  cargoTestFlags = [
+    "--lib"
+    "--bins"
+    "--tests"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+
+    # `cargoTestFlags` above runs upstream's suite against the build tree. This
+    # runs the INSTALLED binary, with the flag set a dart-sass build script
+    # passes, and pins the bytes it emits — including the CSS Color 4
+    # serialization that is the reason to reach for this compiler rather than
+    # an older one, which no exit code would catch drifting.
+    tests.compiles-a-stylesheet =
+      runCommand "sasso-compiles-a-stylesheet"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          cat > in.scss <<'SCSS'
+          @use "sass:color";
+
+          $brand: #2a7ae2;
+          $gap: 4px;
+
+          .button {
+            color: $brand;
+            padding: $gap * 2;
+
+            &:hover {
+              color: color.adjust($brand, $lightness: -10%);
+            }
+
+            .icon + .label {
+              margin-inline-start: $gap;
+            }
+          }
+          SCSS
+
+          sasso --no-error-css --stop-on-error --no-color --quiet --quiet-deps \
+            --style=compressed --no-source-map in.scss:out.css
+
+          cat > expected.css <<'CSS'
+          .button{color:#2a7ae2;padding:8px}.button:hover{color:rgb(10.1976989143%,38.3292821261%,74.9003403014%)}.button .icon+.label{margin-inline-start:4px}
+          CSS
+
+          if ! diff -u expected.css out.css; then
+            echo "sasso's output changed; see the diff above" >&2
+            exit 1
+          fi
+          touch $out
+        '';
+  };
+
+  meta = {
+    description = "Pure-Rust SCSS to CSS compiler (a dart-sass alternative)";
+    longDescription = ''
+      sasso compiles SCSS and the indented Sass syntax to CSS with no runtime
+      dependencies: no libsass, no Dart VM, no native add-ons. It passes 98.9%
+      of the attempted sass-spec suite byte-for-byte against dart-sass, and
+      ships as a CLI with a dart-sass-compatible command line, a Rust library,
+      a C ABI, and a WebAssembly build for JavaScript build tools.
+    '';
+    homepage = "https://github.com/momiji-rs/sasso";
+    changelog = "https://github.com/momiji-rs/sasso/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "sasso";
+    maintainers = with lib.maintainers; [ linyiru ];
+    platforms = lib.platforms.unix;
+  };
+})
