From: "elysia" <138299204+NikoPit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agent-desktop: init at 1.3.1
Date: Wed, 25 Nov 2026 19:21:55 +0000
Message-ID: <593240.patch.21bfe31868ce@nixpkgs.nixlore.dev>
In-Reply-To: <593240@nixpkgs.nixlore.dev>
References: <593240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593240/commits/21bfe31868cec2470f58b4417364f4158533b599
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex, GPT-6
Assisted-by: OpenAI Codex, GPT-6.1-sol
---
 .../deprecated-declaration.patch              | 15 +++++
 pkgs/by-name/ag/agent-desktop/package.nix     | 59 +++++++++++++++++++
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/ag/agent-desktop/deprecated-declaration.patch
 create mode 100644 pkgs/by-name/ag/agent-desktop/package.nix

diff --git a/pkgs/by-name/ag/agent-desktop/deprecated-declaration.patch b/pkgs/by-name/ag/agent-desktop/deprecated-declaration.patch
new file mode 100644
index 000000000000..473861e59575
--- /dev/null
+++ b/pkgs/by-name/ag/agent-desktop/deprecated-declaration.patch
@@ -0,0 +1,15 @@
+diff --git a/crates/macos/src/system/launch_bridge.m b/crates/macos/src/system/launch_bridge.m
+index 90595b4..8526149 100644
+--- a/crates/macos/src/system/launch_bridge.m
++++ b/crates/macos/src/system/launch_bridge.m
+@@ -142,7 +142,10 @@ bool agent_desktop_open_application(
+         if ([request[@"bundle_id"] boolValue]) {
+             url = [workspace URLForApplicationWithBundleIdentifier:identifier];
+         } else {
++#pragma clang diagnostic push
++#pragma clang diagnostic ignored "-Wdeprecated-declarations"
+             NSString *path = [workspace fullPathForApplication:identifier];
++#pragma clang diagnostic pop
+             if (path != nil) {
+                 url = [NSURL fileURLWithPath:path];
+             }
diff --git a/pkgs/by-name/ag/agent-desktop/package.nix b/pkgs/by-name/ag/agent-desktop/package.nix
new file mode 100644
index 000000000000..d0cd6f6dbfc3
--- /dev/null
+++ b/pkgs/by-name/ag/agent-desktop/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "agent-desktop";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "vercel-labs";
+    repo = "agent-desktop";
+    rev = "v1.3.1";
+    hash = "sha256-/SZ2AR1ww8pcUeffEk1Np24M3roiS1yXNQyCle82T5Q=";
+  };
+
+  cargoHash = "sha256-VlPyMlUtTm7v3AHbCiippZLAOGM4yH3+Oc2B9ZAOJ1g=";
+
+  cargoBuildFlags = [
+    "-p"
+    "agent-desktop"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-p"
+    "agent-desktop-macos"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "-p"
+    "agent-desktop-linux"
+  ];
+
+  # Workspace tests select platform-specific crates and live desktop checks.
+  doCheck = false;
+  buildInputs = [ zlib ];
+  patches = [ ./deprecated-declaration.patch ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postInstall = ''
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      install -Dm755 target/${stdenv.hostPlatform.rust.rustcTarget}/release/agent-desktop-macos-helper $out/bin/agent-desktop-macos-helper
+    ''}
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm755 target/${stdenv.hostPlatform.rust.rustcTarget}/release/agent-desktop-linux-clipboard-owner $out/bin/agent-desktop-linux-clipboard-owner
+    ''}
+  '';
+
+  meta = {
+    description = "Computer use CLI for AI agents";
+    homepage = "https://github.com/vercel-labs/agent-desktop";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.NikoPit ];
+    mainProgram = "agent-desktop";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+  };
+}
