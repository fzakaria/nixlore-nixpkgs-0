From: "Brenner Cruvinel" <brenner@hoffresearch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] urna: init at 0.5.6
Date: Wed, 14 Oct 2026 18:10:16 +0000
Message-ID: <574086.patch.59cc8e91d8ed@nixpkgs.nixlore.dev>
In-Reply-To: <574086@nixpkgs.nixlore.dev>
References: <574086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574086/commits/59cc8e91d8edb8c47e74d3e094489408a099b38e
X-GitHub-Login: brennercruvinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ur/urna/package.nix | 51 ++++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ur/urna/package.nix

diff --git a/pkgs/by-name/ur/urna/package.nix b/pkgs/by-name/ur/urna/package.nix
new file mode 100644
index 000000000000..6ce924f4a2df
--- /dev/null
+++ b/pkgs/by-name/ur/urna/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "urna";
+  version = "0.5.6";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hoffresearch";
+    repo = "urna";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UGUtyhrRSwjAvQt+0Y3LjYzrQx7aPUgt9vYulsDoQMs=";
+  };
+
+  cargoHash = "sha256-026wYjJ0+mskY21h2T30zQGDJ29EG3Q7pqKFJEyOg5s=";
+
+  cargoBuildFlags = [
+    "-p"
+    "urna"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "urna"
+  ];
+
+  # build.rs names the binary a release of this version, so `urna setup`
+  # fetches that release's embedder payload.
+  env.URNA_RELEASE_TAG = "v${finalAttrs.version}";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Offline-first vector database in one file, with citations you can verify";
+    homepage = "https://urna.dev";
+    changelog = "https://github.com/hoffresearch/urna/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ brennercruvinel ];
+    mainProgram = "urna";
+    platforms = lib.platforms.unix;
+  };
+})
