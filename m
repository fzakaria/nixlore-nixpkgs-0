From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] venator: init at 1.0.4
Date: Thu, 13 Nov 2025 00:56:52 +0000
Message-ID: <461098.patch.2ce27f35995b@nixpkgs.nixlore.dev>
In-Reply-To: <461098@nixpkgs.nixlore.dev>
References: <461098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461098/commits/2ce27f35995bb7dde88626137274299ec451ebd8
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/venator/package.nix | 81 +++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/ve/venator/package.nix

diff --git a/pkgs/by-name/ve/venator/package.nix b/pkgs/by-name/ve/venator/package.nix
new file mode 100644
index 000000000000..fcdfbd78d318
--- /dev/null
+++ b/pkgs/by-name/ve/venator/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchNpmDeps,
+  cargo-tauri,
+  glib-networking,
+  nodejs,
+  npmHooks,
+  openssl,
+  pkg-config,
+  webkitgtk_4_1,
+  wrapGAppsHook4,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "venator";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "kmdreko";
+    repo = "venator";
+    tag = "v1.0.4";
+    hash = "sha256-qjSB/XAxB/VbO4m9Gg/XP9332WaSm/d/ejSTrHRchHg=";
+  };
+
+  cargoRoot = "venator-app";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  cargoHash = "sha256-OLtWDJuK9fXbpjUfidLP2nKdD49cWmqWI92bhV29054=";
+
+  # Nasty honestly.
+  postPatch = ''
+    cp ${finalAttrs.src}/venator-app/package.json .
+    cp ${finalAttrs.src}/venator-app/package-lock.json .
+    cp ${finalAttrs.src}/Cargo.lock venator-app/
+  '';
+
+  # Assuming our app's frontend uses `npm` as a package manager
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/venator-app";
+    hash = "sha256-DnpqX+B0s2d5GwftPh2rpBvUuZpzG+i4+jdgcaB7fIg=";
+  };
+
+  cargoBuildFlags = [
+    "--package"
+    "venator-app"
+  ];
+
+  cargoTestFlags = [
+    "--package"
+    "venator-app"
+  ];
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    openssl
+    webkitgtk_4_1
+  ];
+
+  meta = {
+    description = "OpenTelemetry trace viewer GUI";
+    homepage = "https://github.com/kmdreko/venator";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers._9999years
+    ];
+    mainProgram = "venator";
+  };
+})
