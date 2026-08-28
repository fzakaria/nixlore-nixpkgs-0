From: "rayhem" <me@rayhem.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claurst: init at 0.1.7
Date: Fri, 28 Aug 2026 17:32:44 +0000
Message-ID: <557454.patch.ef9c3e76bfa2@nixpkgs.nixlore.dev>
In-Reply-To: <557454@nixpkgs.nixlore.dev>
References: <557454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557454/commits/ef9c3e76bfa294023cf7e535f10207f264a3ed38
X-GitHub-Login: rayhem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Anthropic, claude-sonnet-5)
---
 maintainers/maintainer-list.nix     |  4 +-
 pkgs/by-name/cl/claurst/package.nix | 80 +++++++++++++++++++++++++++++
 2 files changed, 82 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/cl/claurst/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2c191a991256..a767dc9c0b9b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23999,10 +23999,10 @@
     name = "David McKay";
   };
   rayhem = {
-    email = "glosser1@gmail.com";
+    email = "me@rayhem.dev";
     github = "rayhem";
     githubId = 49202382;
-    name = "Connor Glosser";
+    name = "rayhem";
   };
   raylas = {
     email = "r@raymond.sh";
diff --git a/pkgs/by-name/cl/claurst/package.nix b/pkgs/by-name/cl/claurst/package.nix
new file mode 100644
index 000000000000..c1b7990cd5a0
--- /dev/null
+++ b/pkgs/by-name/cl/claurst/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  gitMinimal,
+  cacert,
+  versionCheckHook,
+  nix-update-script,
+  alsa-lib,
+  dbus,
+  libxcb,
+  libxkbcommon,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "claurst";
+  version = "0.1.7";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kuberwastaken";
+    repo = "claurst";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-36U4Wh99sEK/iJfYo914OkREEhwys6zZQz1tIwIPfpc=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src-rust";
+
+  cargoHash = "sha256-Xr9AuV5hp9DuyMBeSAv+3hOuC0P2lkli837FA+FJHw0=";
+
+  # acp_smoke.rs spawns the built binary, which eagerly constructs a Bedrock
+  # reqwest client on startup (crates/api/src/providers/bedrock.rs); rustls
+  # needs a real CA bundle for that or it panics before it can speak ACP.
+  nativeCheckInputs = [ cacert ];
+  preCheck = ''
+    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
+  '';
+
+  # aws-lc-sys (rustls' default crypto provider) and btls-sys (BoringSSL fork
+  # behind wreq, used for Anthropic TLS fingerprint impersonation) each vendor
+  # and build a BoringSSL-family C/C++ tree via cmake, with btls-sys also
+  # generating its FFI bindings with bindgen.
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    gitMinimal # btls-sys runs `git init`/`git apply` to patch its vendored BoringSSL tree
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    alsa-lib # cpal, behind the default `voice` feature
+    dbus # xcap's Wayland portal / D-Bus screenshot backend
+    libxcb # xcap's X11 screenshot backend
+    libxkbcommon # enigo's keysym translation
+  ];
+
+  checkFlags = [
+    # asserts no tracked file path contains the substring "build/"; false-positives
+    # in the Nix build sandbox because its build root is literally /build, so every
+    # tempfile::tempdir() path starts with /build/... regardless of gitignore matching
+    "--skip=gitignore_respected"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open-source multi-provider terminal coding agent";
+    homepage = "https://github.com/kuberwastaken/claurst";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.rayhem ];
+    mainProgram = "claurst";
+    platforms = lib.platforms.linux;
+  };
+})
