From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mdbook-pandoc: init at 0.6.4
Date: Sat, 04 Oct 2025 18:02:55 +0000
Message-ID: <448587.patch.26f34d7fa0a3@nixpkgs.nixlore.dev>
In-Reply-To: <448587@nixpkgs.nixlore.dev>
References: <448587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448587/commits/26f34d7fa0a33b135c906d24c00c3cfb03222a9c
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-pandoc/package.nix | 70 +++++++++++++++++++++++
 pkgs/by-name/md/mdbook-pandoc/wrapper.nix | 14 +++++
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/md/mdbook-pandoc/package.nix
 create mode 100644 pkgs/by-name/md/mdbook-pandoc/wrapper.nix

diff --git a/pkgs/by-name/md/mdbook-pandoc/package.nix b/pkgs/by-name/md/mdbook-pandoc/package.nix
new file mode 100644
index 000000000000..1371d039b1e9
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-pandoc/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  callPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  pandoc,
+  rustPlatform,
+  texliveSmall,
+}:
+
+let
+  self = rustPlatform.buildRustPackage {
+    pname = "mdbook-pandoc";
+    version = "0.6.4";
+
+    src = fetchFromGitHub {
+      owner = "max-heller";
+      repo = "mdbook-pandoc";
+      rev= "v${self.version}";
+      hash = "sha256-WaRcNfVfex9ujZ1fD8NhQ72phUh4WgyZtI3zuZ63Koc=";
+    };
+
+    cargoHash = "sha256-XT/YkR8kRJ30bCXmfxKQJQL7tPl+eAPr4jIhmStJ8TM=";
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    nativeCheckInputs = [
+      pandoc
+      # some tests require pdflatex
+      texliveSmall
+    ];
+
+    checkFlags = let
+      skippedTests = [
+      # require network access
+      "remote_images"
+      "cargo_book"
+      "mdbook_guide"
+      "nomicon"
+      "rust_book"
+      "rust_by_example"
+      "rust_edition_guide"
+      "rust_embedded"
+      "rust_reference"
+      "rustc_dev_guide"
+      # failed because pandoc
+      "code_block_with_very_long_line"
+      "code_block_with_very_long_line_with_special_characters"
+      ];
+    in
+      builtins.map (x: "--skip " + x) skippedTests;
+
+    passthru = {
+      wrapper = callPackage ./wrapper.nix { };
+    };
+
+    meta = {
+      homepage = "https://github.com/max-heller/mdbook-pandoc";
+      description = "A mdbook backend powered by Pandoc";
+      changelog = "https://github.com/max-heller/mdbook-pandoc/releases/tag/${self.src.rev}";
+      license = with lib.licenses; [
+        asl20
+        /* or */
+        mit
+      ];
+      maintainers = with lib.maintainers; [ AndersonTorres ];
+    };
+  };
+in
+self
diff --git a/pkgs/by-name/md/mdbook-pandoc/wrapper.nix b/pkgs/by-name/md/mdbook-pandoc/wrapper.nix
new file mode 100644
index 000000000000..3d8d69a07398
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-pandoc/wrapper.nix
@@ -0,0 +1,14 @@
+{
+  mdbook-pandoc,
+  pandoc,
+  symlinkJoin,
+}:
+
+symlinkJoin {
+  name = "mdbook-pandoc-wrapped-${mdbook-pandoc.version}";
+
+  paths = [
+    mdbook-pandoc
+    pandoc
+  ];
+}
