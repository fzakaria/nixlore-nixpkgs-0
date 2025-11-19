From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.eamodio.gitlens: fix build, disable minification
Date: Wed, 19 Nov 2025 10:36:35 +0000
Message-ID: <463145.patch.6019e413b8e0@nixpkgs.nixlore.dev>
In-Reply-To: <463145@nixpkgs.nixlore.dev>
References: <463145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463145/commits/6019e413b8e0fdfa4899a00ed513ad57df04092f
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/eamodio.gitlens/default.nix    |  4 +
 .../gitlens-disable-swc-minification.patch    | 91 +++++++++++++++++++
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/eamodio.gitlens/gitlens-disable-swc-minification.patch

diff --git a/pkgs/applications/editors/vscode/extensions/eamodio.gitlens/default.nix b/pkgs/applications/editors/vscode/extensions/eamodio.gitlens/default.nix
index e6adba435fe6..8cf9c227b22c 100644
--- a/pkgs/applications/editors/vscode/extensions/eamodio.gitlens/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/eamodio.gitlens/default.nix
@@ -22,6 +22,10 @@ let
       hash = "sha256-9XEv50WIG1BJenY9MswES6d72Ead2VqW5dgBr7Eu8ek=";
     };
 
+    patches = [
+      ./gitlens-disable-swc-minification.patch
+    ];
+
     pnpmDeps = pnpm.fetchDeps {
       inherit (finalAttrs) pname version src;
       fetcherVersion = 2;
diff --git a/pkgs/applications/editors/vscode/extensions/eamodio.gitlens/gitlens-disable-swc-minification.patch b/pkgs/applications/editors/vscode/extensions/eamodio.gitlens/gitlens-disable-swc-minification.patch
new file mode 100644
index 000000000000..4124ce41ce39
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/eamodio.gitlens/gitlens-disable-swc-minification.patch
@@ -0,0 +1,91 @@
+diff --git a/webpack.config.mjs b/webpack.config.mjs
+index 9d3de47..926fb40 100644
+--- a/webpack.config.mjs
++++ b/webpack.config.mjs
+@@ -259,31 +259,7 @@ function getExtensionConfig(target, mode, env) {
+ 			path: target === 'webworker' ? path.join(__dirname, 'dist', 'browser') : path.join(__dirname, 'dist'),
+ 		},
+ 		optimization: {
+-			minimizer: [
+-				new TerserPlugin({
+-					minify: TerserPlugin.swcMinify,
+-					extractComments: false,
+-					parallel: true,
+-					terserOptions: {
+-						compress: {
+-							drop_debugger: true,
+-							drop_console: true,
+-							ecma: 2020,
+-							// Keep the class names otherwise @log won't provide a useful name
+-							keep_classnames: true,
+-							module: true,
+-						},
+-						format: {
+-							comments: false,
+-							ecma: 2020,
+-						},
+-						mangle: {
+-							// Keep the class names otherwise @log won't provide a useful name
+-							keep_classnames: true,
+-						},
+-					},
+-				}),
+-			],
++			minimizer: [],
+ 			splitChunks:
+ 				target === 'webworker'
+ 					? false
+@@ -576,52 +552,7 @@ function getWebviewConfig(webviews, overrides, mode, env) {
+ 			outputModule: true,
+ 		},
+ 		optimization: {
+-			minimizer:
+-				mode === 'production'
+-					? [
+-							new TerserPlugin({
+-								minify: TerserPlugin.swcMinify,
+-								extractComments: false,
+-								parallel: true,
+-								terserOptions: {
+-									compress: {
+-										drop_debugger: true,
+-										drop_console: true,
+-										ecma: 2020,
+-										// Keep the class names otherwise @log won't provide a useful name
+-										keep_classnames: true,
+-										module: true,
+-									},
+-									format: {
+-										comments: false,
+-										ecma: 2020,
+-									},
+-									mangle: {
+-										// Keep the class names otherwise @log won't provide a useful name
+-										keep_classnames: true,
+-									},
+-								},
+-							}),
+-							new ImageMinimizerPlugin({
+-								deleteOriginalAssets: true,
+-								generator: [imageGeneratorConfig],
+-							}),
+-							new CssMinimizerPlugin({
+-								minimizerOptions: {
+-									preset: [
+-										'cssnano-preset-advanced',
+-										{
+-											autoprefixer: false,
+-											discardUnused: false,
+-											mergeIdents: false,
+-											reduceIdents: false,
+-											zindex: false,
+-										},
+-									],
+-								},
+-							}),
+-						]
+-					: [],
++			minimizer: [],
+ 			splitChunks: {
+ 				// Disable all non-async code splitting
+ 				// chunks: () => false,
