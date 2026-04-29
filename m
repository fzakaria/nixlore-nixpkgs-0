From: "Shinya Tsunematsu" <s@tnmt.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roots: init at 0.4.1
Date: Wed, 29 Apr 2026 14:20:33 +0000
Message-ID: <514745.patch.b99af4759058@nixpkgs.nixlore.dev>
In-Reply-To: <514745@nixpkgs.nixlore.dev>
References: <514745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514745/commits/b99af47590585a5f04091758befa500744c0e507
X-GitHub-Login: tnmt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool for exploring multiple root directories such as those in
a monorepo project.

https://github.com/k1LoW/roots

Assisted-by: Claude Code (Claude Opus 4.7)
---
 maintainers/maintainer-list.nix   |  6 ++++
 pkgs/by-name/ro/roots/package.nix | 53 +++++++++++++++++++++++++++++++
 pkgs/by-name/ro/roots/test.nix    | 17 ++++++++++
 3 files changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/ro/roots/package.nix
 create mode 100644 pkgs/by-name/ro/roots/test.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5dcf220d941a..60197a806622 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27712,6 +27712,12 @@
     githubId = 9853194;
     name = "Philipp Bartsch";
   };
+  tnmt = {
+    email = "s@tnmt.info";
+    github = "tnmt";
+    githubId = 56112;
+    name = "Shinya Tsunematsu";
+  };
   toast = {
     name = "Toast";
     github = "toast003";
diff --git a/pkgs/by-name/ro/roots/package.nix b/pkgs/by-name/ro/roots/package.nix
new file mode 100644
index 000000000000..6e28baab495e
--- /dev/null
+++ b/pkgs/by-name/ro/roots/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  callPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "roots";
+  version = "0.4.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "k1LoW";
+    repo = "roots";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ACMRfWY/lhc3C/KVhuUyS1rgkSHGWPxZrmYt+pXupJI=";
+  };
+
+  vendorHash = "sha256-uxcT5VzlTCxxnx09p13mot0wVbbas/otoHdg7QSDt4E=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/k1LoW/roots/version.Version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.monorepo-detection = callPackage ./test.nix { roots = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    description = "Tool for exploring multiple root directories such as those in a monorepo project";
+    longDescription = ''
+      roots discovers root directories of projects (those containing files
+      like package.json, go.mod, or Cargo.toml) and prints their paths.
+      It is useful for locating each subproject in a monorepo and feeding
+      the results into other tools.
+    '';
+    homepage = "https://github.com/k1LoW/roots";
+    changelog = "https://github.com/k1LoW/roots/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "roots";
+    maintainers = with lib.maintainers; [ tnmt ];
+  };
+})
diff --git a/pkgs/by-name/ro/roots/test.nix b/pkgs/by-name/ro/roots/test.nix
new file mode 100644
index 000000000000..9f91513fb737
--- /dev/null
+++ b/pkgs/by-name/ro/roots/test.nix
@@ -0,0 +1,17 @@
+{ runCommand, roots }:
+
+runCommand "roots-monorepo-detection"
+  {
+    nativeBuildInputs = [ roots ];
+  }
+  ''
+    mkdir -p repo/packages/foo repo/packages/bar
+    touch repo/go.mod repo/packages/foo/package.json repo/packages/bar/Cargo.toml
+    cd repo
+    output=$(roots)
+    echo "$output"
+    grep -qE '/repo$' <<< "$output"
+    grep -qE '/repo/packages/foo$' <<< "$output"
+    grep -qE '/repo/packages/bar$' <<< "$output"
+    touch $out
+  ''
