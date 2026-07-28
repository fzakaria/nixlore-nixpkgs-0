From: "Oliver Kopp" <kopp.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] authpass: enable __structuredAttrs
Date: Tue, 28 Jul 2026 13:19:25 +0000
Message-ID: <546687.patch.bb7d5b7e7f14@nixpkgs.nixlore.dev>
In-Reply-To: <546687@nixpkgs.nixlore.dev>
References: <546687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546687/commits/bb7d5b7e7f14144a0a24990abe002ef62d682099
X-GitHub-Login: koppor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for new by-name packages (NPV-166). The Dart/Flutter build
support is not structured-attrs aware, so work around two issues in
the package until that is fixed at the infrastructure level:

- passAsFile is ignored under structured attrs, leaving
  $pubspecLockFilePath empty; materialize the pubspec lock from
  .attrs.json in preConfigure.
- The default buildPhase expands $flutterBuildFlags unquoted, which
  under structured attrs yields only the first list element and would
  silently drop the -t entrypoint flag; expand the array explicitly.

Assisted-by: Claude Code (Claude Fable 5, model claude-fable-5)
---
 pkgs/by-name/au/authpass/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/by-name/au/authpass/package.nix b/pkgs/by-name/au/authpass/package.nix
index e94f63f317c9..794b98f46a94 100644
--- a/pkgs/by-name/au/authpass/package.nix
+++ b/pkgs/by-name/au/authpass/package.nix
@@ -95,6 +95,30 @@ flutter344.buildFlutterApplication (
       "--dart-define=AUTHPASS_PACKAGE_NAME=design.codeux.authpass"
     ];
 
+    __structuredAttrs = true;
+
+    # buildDartApplication passes the pubspec lock via passAsFile, which Nix
+    # ignores under structured attrs, leaving $pubspecLockFilePath empty.
+    # Materialize it from .attrs.json instead; this runs before the
+    # `ln -sf "$pubspecLockFilePath" pubspec.lock` appended by the builder.
+    preConfigure = ''
+      jq -r '.pubspecLockFile' "$NIX_ATTRS_JSON_FILE" > "$NIX_BUILD_TOP/pubspec-lock.json"
+      pubspecLockFilePath="$NIX_BUILD_TOP/pubspec-lock.json"
+    '';
+
+    # buildFlutterApplication's default buildPhase expands $flutterBuildFlags
+    # unquoted, which under structured attrs yields only the first list
+    # element and would silently drop the -t entrypoint flag above.
+    buildPhase = ''
+      runHook preBuild
+
+      mkdir -p build/flutter_assets/fonts
+
+      flutter build linux -v --split-debug-info="$debug" "''${flutterBuildFlags[@]}"
+
+      runHook postBuild
+    '';
+
     nativeBuildInputs = [ pkg-config ];
 
     buildInputs = [
