From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] prettier-plugin-ruby: init at 4.0.4
Date: Sun, 14 Sep 2025 16:36:28 +0000
Message-ID: <442943.patch.f3b620911aa5@nixpkgs.nixlore.dev>
In-Reply-To: <442943@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943/commits/f3b620911aa5cc9c94da326e115bbef9b99b966f
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier/plugins/default.nix  | 15 ++++
 .../plugins/prettier/plugin-ruby/default.nix  | 69 +++++++++++++++++++
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix

diff --git a/pkgs/by-name/pr/prettier/plugins/default.nix b/pkgs/by-name/pr/prettier/plugins/default.nix
index 33d1f696e056..bf1d8ae1986a 100644
--- a/pkgs/by-name/pr/prettier/plugins/default.nix
+++ b/pkgs/by-name/pr/prettier/plugins/default.nix
@@ -1,6 +1,7 @@
 {
   fetchFromGitHub,
   fetchYarnDeps,
+  gems,
   nodejs,
   pnpm_9,
   stdenv,
@@ -30,4 +31,18 @@
       pnpm_9
       ;
   };
+
+  ## Prettier: failed to parse buffer
+  prettier-plugin-ruby = import ./prettier/plugin-ruby {
+    inherit
+      fetchFromGitHub
+      fetchYarnDeps
+      gems
+      nodejs
+      stdenv
+      yarnBuildHook
+      yarnConfigHook
+      yarnInstallHook
+      ;
+  };
 }
diff --git a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix
new file mode 100644
index 000000000000..0fe49dc2f7f0
--- /dev/null
+++ b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix
@@ -0,0 +1,69 @@
+/**
+  ## Attributions
+
+  - https://nixos.wiki/wiki/Packaging/Ruby
+  - https://github.com/NixOS/nixpkgs/blob/711f1d946e67ccf0e2191d85a1c0d0dcfb5df704/doc/languages-frameworks/ruby.section.md
+*/
+{
+  fetchFromGitHub,
+  fetchYarnDeps,
+  gems,
+  nodejs,
+  stdenv,
+  yarnBuildHook,
+  yarnConfigHook,
+  yarnInstallHook,
+  ...
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prettier-plugin-ruby";
+  packageName = "@prettier/plugin-ruby";
+  version = "4.0.4";
+
+  src = fetchFromGitHub {
+    owner = "prettier";
+    repo = "plugin-ruby";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gEgs2L7q6WX/Cwtf4hsFzKZeJs2oXBckfQxINq2/Ahg=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-KG6LwkBN3Ao85mIt244SNzOsLNxYM/g9meWJ5AknHis=";
+  };
+
+  yarnKeepDevDeps = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    ## Note: source code is raw/vanilla Oracle™ JavaScript® and Ruby so no build needed
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    cp -r . $out
+  '';
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    nodejs
+  ];
+
+  buildInputs = with gems; [
+    prettier_print
+    syntax_tree
+    syntax_tree-haml
+    syntax_tree-rbs
+  ];
+
+  meta = {
+    description = "Prettier Ruby Plugin";
+    homepage = "https://github.com/prettier/prettier-ruby#readme";
+    license = "MIT";
+  };
+})
