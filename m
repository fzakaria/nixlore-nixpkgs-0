From: "Jules Amonith" <examosa@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] within: init at 1.1.4
Date: Thu, 09 Oct 2025 22:20:30 +0000
Message-ID: <450469.patch.9822b4ff4b12@nixpkgs.nixlore.dev>
In-Reply-To: <450469@nixpkgs.nixlore.dev>
References: <450469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450469/commits/9822b4ff4b121918374efda3756f1379d7d315ff
X-GitHub-Login: examosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/within/package.nix | 62 ++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/wi/within/package.nix

diff --git a/pkgs/by-name/wi/within/package.nix b/pkgs/by-name/wi/within/package.nix
new file mode 100644
index 000000000000..1a4d28b335d3
--- /dev/null
+++ b/pkgs/by-name/wi/within/package.nix
@@ -0,0 +1,62 @@
+{
+  fetchFromCodeberg,
+  lib,
+  stdenv,
+  versionCheckHook,
+  nix-update-script,
+  runCommand,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "within";
+  version = "1.1.4";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "sjmulder";
+    repo = "within";
+    tag = finalAttrs.version;
+    hash = "sha256-UyOgEe07K1LW5IbB7ngxelp+9Njq/NPPkWw3sxAQyVY=";
+  };
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  preVersionCheck = ''
+    versionCheckProgram=$(type -P echo)
+    versionCheckProgramArg=$(head -n 1 CHANGELOG.md)
+  '';
+
+  dontVersionCheck = lib.hasInfix "unstable" finalAttrs.version;
+
+  installFlags = [ "PREFIX:=$(out)" ];
+
+  passthru = {
+    tests.within =
+      runCommand "within-test"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          mkdir $out
+          result=$(within $PWD $out - pwd)
+          expected=$(printf '%s\n' "$PWD: $PWD" "$out: $out")
+          test "$result" = "$expected"
+        '';
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://codeberg.org/sjmulder/within";
+    description = "Run a command in other directories";
+    changelog = "https://codeberg.org/sjmulder/within/src/tag/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.examosa ];
+    platforms = lib.platforms.all;
+    mainProgram = "within";
+  };
+})
