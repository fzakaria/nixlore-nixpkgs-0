From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint-plugins: update
Date: Wed, 14 Jan 2026 06:25:13 +0000
Message-ID: <479942.patch.f9035839f873@nixpkgs.nixlore.dev>
In-Reply-To: <479942@nixpkgs.nixlore.dev>
References: <479942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479942/commits/f9035839f873a75fadd27a9a0ba312d26bf23677
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit dd373639f916886496d75a9e2e25641272d1c7b0)
---
 .../dp/dprint/plugins/dprint-plugin-biome.nix |  3 ++-
 .../dprint/plugins/dprint-plugin-jupyter.nix  |  6 +++---
 .../dp/dprint/plugins/dprint-plugin-mago.nix  | 14 +++++++++++++
 .../dp/dprint/plugins/dprint-plugin-oxc.nix   | 21 +++++++++++++++++++
 .../dp/dprint/plugins/dprint-plugin-ruff.nix  |  6 +++---
 .../dp/dprint/plugins/g-plane-malva.nix       |  6 +++---
 .../dp/dprint/plugins/g-plane-markup_fmt.nix  |  6 +++---
 .../dp/dprint/plugins/g-plane-pretty_yaml.nix |  6 +++---
 8 files changed, 52 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix
 create mode 100644 pkgs/by-name/dp/dprint/plugins/dprint-plugin-oxc.nix

diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix
index cd93655d879b..4ae0088d3625 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix
@@ -1,6 +1,6 @@
 { mkDprintPlugin }:
 mkDprintPlugin {
-  description = "Biome (JS/TS) wrapper plugin";
+  description = "Biome (JS/TS/JSON) wrapper plugin";
   hash = "sha256-P5mAFdr+vw6ogju0Qg6E9sbuTASaZD1Wr4BHt70lCy8=";
   initConfig = {
     configExcludes = [ "**/node_modules" ];
@@ -12,6 +12,7 @@ mkDprintPlugin {
       "jsx"
       "cjs"
       "mjs"
+      "json"
     ];
   };
   pname = "dprint-plugin-biome";
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix
index 3d9ddd97834b..cf6756614afc 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix
@@ -1,7 +1,7 @@
 { mkDprintPlugin }:
 mkDprintPlugin {
   description = "Jupyter notebook code block formatter";
-  hash = "sha256-IlGwt2TnKeH9NwmUmU1keaTInXgYQVLIPNnr30A9lsM=";
+  hash = "sha256-7qM9MTTvvuPfx3WScO3jR0GEb8L0kHg24BJLsJYBiZg=";
   initConfig = {
     configExcludes = [ ];
     configKey = "jupyter";
@@ -9,6 +9,6 @@ mkDprintPlugin {
   };
   pname = "dprint-plugin-jupyter";
   updateUrl = "https://plugins.dprint.dev/dprint/jupyter/latest.json";
-  url = "https://plugins.dprint.dev/jupyter-0.2.0.wasm";
-  version = "0.2.0";
+  url = "https://plugins.dprint.dev/jupyter-0.2.1.wasm";
+  version = "0.2.1";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix
new file mode 100644
index 000000000000..4618fe01e116
--- /dev/null
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix
@@ -0,0 +1,14 @@
+{ mkDprintPlugin }:
+mkDprintPlugin {
+  description = "Mago (PHP) wrapper plugin";
+  hash = "sha256-QnQ82e+AGqVCJQiMqYOxGl9vDwnqTCu6aFRwOK39QTM=";
+  initConfig = {
+    configExcludes = [ ];
+    configKey = "mago";
+    fileExtensions = [ "php" ];
+  };
+  pname = "dprint-plugin-mago";
+  updateUrl = "https://plugins.dprint.dev/dprint/mago/latest.json";
+  url = "https://plugins.dprint.dev/mago-0.0.1.wasm";
+  version = "0.0.1";
+}
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-oxc.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-oxc.nix
new file mode 100644
index 000000000000..847cd6fc487c
--- /dev/null
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-oxc.nix
@@ -0,0 +1,21 @@
+{ mkDprintPlugin }:
+mkDprintPlugin {
+  description = "Oxc (JS/TS) wrapper plugin";
+  hash = "sha256-BctJI87x82s3gpCovPSbGp+PfdBuYRZnXeCWWyFHpRs=";
+  initConfig = {
+    configExcludes = [ "**/node_modules" ];
+    configKey = "oxc";
+    fileExtensions = [
+      "ts"
+      "tsx"
+      "js"
+      "jsx"
+      "cjs"
+      "mjs"
+    ];
+  };
+  pname = "dprint-plugin-oxc";
+  updateUrl = "https://plugins.dprint.dev/dprint/oxc/latest.json";
+  url = "https://plugins.dprint.dev/oxc-0.2.0.wasm";
+  version = "0.2.0";
+}
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix
index d83c0588a4ff..03aa8313ac7e 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix
@@ -1,7 +1,7 @@
 { mkDprintPlugin }:
 mkDprintPlugin {
   description = "Ruff (Python) wrapper plugin";
-  hash = "sha256-qT+6zPbX3KrONXshwzLoGTWRXM93VKO0lN9ycJujEDM=";
+  hash = "sha256-kKdkIV4QbJZ8njBd8jVhwQsi7I3+PqWT/e3ORqWV7yQ=";
   initConfig = {
     configExcludes = [ ];
     configKey = "ruff";
@@ -12,6 +12,6 @@ mkDprintPlugin {
   };
   pname = "dprint-plugin-ruff";
   updateUrl = "https://plugins.dprint.dev/dprint/ruff/latest.json";
-  url = "https://plugins.dprint.dev/ruff-0.6.1.wasm";
-  version = "0.6.1";
+  url = "https://plugins.dprint.dev/ruff-0.6.12.wasm";
+  version = "0.6.12";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix b/pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix
index 89a3b44c0e48..e884633d88aa 100644
--- a/pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix
+++ b/pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix
@@ -1,7 +1,7 @@
 { mkDprintPlugin }:
 mkDprintPlugin {
   description = "CSS, SCSS, Sass and Less formatter";
-  hash = "sha256-IAIix6c9/GNDZsRk95T/rpvMh7HqFgBoq5KDVYHHOjU=";
+  hash = "sha256-6ioZNF6j8y0ObHbPdNrjz3eH+WMQdry4s624eTDLnX8=";
   initConfig = {
     configExcludes = [ "**/node_modules" ];
     configKey = "malva";
@@ -14,6 +14,6 @@ mkDprintPlugin {
   };
   pname = "g-plane-malva";
   updateUrl = "https://plugins.dprint.dev/g-plane/malva/latest.json";
-  url = "https://plugins.dprint.dev/g-plane/malva-v0.14.3.wasm";
-  version = "0.14.3";
+  url = "https://plugins.dprint.dev/g-plane/malva-v0.15.1.wasm";
+  version = "0.15.1";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix b/pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix
index 633820b9ce32..79aa406a1423 100644
--- a/pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix
+++ b/pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix
@@ -1,7 +1,7 @@
 { mkDprintPlugin }:
 mkDprintPlugin {
   description = "HTML, Vue, Svelte, Astro, Angular, Jinja, Twig, Nunjucks, and Vento formatter";
-  hash = "sha256-TQxHIw5IXZwFA/WzIJ33ZckJNkHwW67lnh0cCGkgmrs=";
+  hash = "sha256-bw7cMRYmqzWYqkp7RjT+HtL5jO6+GW9h/yOGQmw+bbU=";
   initConfig = {
     configExcludes = [ ];
     configKey = "markup";
@@ -19,6 +19,6 @@ mkDprintPlugin {
   };
   pname = "g-plane-markup_fmt";
   updateUrl = "https://plugins.dprint.dev/g-plane/markup_fmt/latest.json";
-  url = "https://plugins.dprint.dev/g-plane/markup_fmt-v0.24.0.wasm";
-  version = "0.24.0";
+  url = "https://plugins.dprint.dev/g-plane/markup_fmt-v0.25.3.wasm";
+  version = "0.25.3";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix b/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix
index 7667e46621f3..3e48919f84fe 100644
--- a/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix
+++ b/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix
@@ -1,7 +1,7 @@
 { mkDprintPlugin }:
 mkDprintPlugin {
   description = "YAML formatter";
-  hash = "sha256-iSh5SRrjQB1hJoKkkup7R+Durcu+cxePa7GDVjwnexU=";
+  hash = "sha256-QKL92nBAMX6xsjUg86AHaaVXHu2wScTKkXXBue66Aa4=";
   initConfig = {
     configExcludes = [ ];
     configKey = "yaml";
@@ -12,6 +12,6 @@ mkDprintPlugin {
   };
   pname = "g-plane-pretty_yaml";
   updateUrl = "https://plugins.dprint.dev/g-plane/pretty_yaml/latest.json";
-  url = "https://plugins.dprint.dev/g-plane/pretty_yaml-v0.5.1.wasm";
-  version = "0.5.1";
+  url = "https://plugins.dprint.dev/g-plane/pretty_yaml-v0.6.0.wasm";
+  version = "0.6.0";
 }
