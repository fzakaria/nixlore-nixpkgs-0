From: "Noah Pederson" <noah@packetlost.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-foks: init at 0.1.1
Date: Sat, 23 Aug 2025 02:37:58 +0000
Message-ID: <436056.patch.208d8c395e43@nixpkgs.nixlore.dev>
In-Reply-To: <436056@nixpkgs.nixlore.dev>
References: <436056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436056/commits/208d8c395e431e54187e048db3b43ebab9f0ca35
X-GitHub-Login: chiefnoah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Noah Pederson <noah@packetlost.dev>
---
 pkgs/by-name/go/go-foks/frontend.nix | 22 ++++++++++
 pkgs/by-name/go/go-foks/package.nix  | 63 ++++++++++++++++++++++++++++
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/go/go-foks/frontend.nix
 create mode 100644 pkgs/by-name/go/go-foks/package.nix

diff --git a/pkgs/by-name/go/go-foks/frontend.nix b/pkgs/by-name/go/go-foks/frontend.nix
new file mode 100644
index 000000000000..ec4929b406e3
--- /dev/null
+++ b/pkgs/by-name/go/go-foks/frontend.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  src,
+  buildNpmPackage,
+  version,
+}:
+buildNpmPackage (finalAttrs: {
+  inherit version src;
+  pname = "go-foks-frontend";
+  npmDepsHash = "sha256-mASu3taprCYP+muRh4b+qUTce7YTdISf/QnmSvUy6Mo=";
+  npmPackFlags = [ "--ignore-scripts" ];
+  # We only need to fetch the deps to be copied into the foks-server binary
+  dontNpmBuild = true;
+  NODE_OPTIONS = "--openssl-legacy-provider";
+  meta = {
+    description = "Web frontend to the Go FOKS implementation.";
+    homepage = "https://github.com/foks-proj/go-foks";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ngp ];
+  };
+  sourceRoot = finalAttrs.src.name + "/server/web/frontend";
+})
diff --git a/pkgs/by-name/go/go-foks/package.nix b/pkgs/by-name/go/go-foks/package.nix
new file mode 100644
index 000000000000..a62fc3ab7c6b
--- /dev/null
+++ b/pkgs/by-name/go/go-foks/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  pkg-config,
+  templ,
+  tailwindcss_4,
+  uglify-js,
+  pcsclite,
+  buildGoModule,
+  fetchFromGitHub,
+  callPackage,
+}:
+let
+  version = "0.1.1";
+  src = fetchFromGitHub {
+    owner = "foks-proj";
+    repo = "go-foks";
+    tag = "v${version}";
+    hash = "sha256-N4sWxYnHeqvG/qcqoqakUbxjtoh8CNPegYPYdrgP+z4=";
+  };
+  go-foks-frontend = callPackage ./frontend.nix { inherit version src; };
+in
+buildGoModule {
+  pname = "go-foks";
+  inherit version src;
+  preBuild = ''
+    # Generate the .go files from .templ files
+    go tool templ generate -path server/web/templates
+    # Copy out the static web assets from the frontend dependencies, they are embedded
+    # using //go:embed directives in the server/web/static/js module
+    cp ${go-foks-frontend}/lib/node_modules/go-foks-frontend/node_modules/htmx.org/dist/htmx.js \
+       server/web/static/js/htmx.js
+    cp ${go-foks-frontend}/lib/node_modules/go-foks-frontend/node_modules/htmx.org/dist/htmx.min.js \
+       ./server/web/static/js/htmx.min.js
+    # Compile CSS and place in module to be embedded
+    tailwindcss -i server/web/frontend/css/input.css -o server/web/static/css/style.css
+    tailwindcss -i server/web/frontend/css/input.css -o server/web/static/css/style.min.css --minify
+    # Generate a minified version of foks.js to be embedded in the go module
+    uglifyjs -c < server/web/static/js/foks.js > server/web/static/js/foks.min.js
+  '';
+  subPackages = [
+    "client/foks"
+    "server/foks-tool"
+    "server/foks-server"
+  ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pcsclite ];
+  nativeBuildInputs = [
+    templ
+    tailwindcss_4
+    uglify-js
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
+  vendorHash = "sha256-8/SVOWMoCfeiuH2As2cC/HLRs1WQIQ4/Ko1olXDq6bo=";
+  meta = {
+    homepage = "https://github.com/foks-proj/go-foks";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ngp ];
+    description = "Go implementation of FOKS server and client";
+    changelog = "https://github.com/foks-proj/go-foks/releases/tag/v${version}";
+    platforms = lib.platforms.all;
+    mainProgram = "foks";
+  };
+}
