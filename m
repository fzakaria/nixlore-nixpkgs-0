From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zentra: init at 0.15.3
Date: Sat, 19 Sep 2026 21:18:50 +0000
Message-ID: <565050.patch.bf89df324b00@nixpkgs.nixlore.dev>
In-Reply-To: <565050@nixpkgs.nixlore.dev>
References: <565050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565050/commits/bf89df324b00369f4bc2f0dc4db1ce4d1741f892
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CLI agent harness tool designed to assist with SAST and DAST

https://github.com/johannus22/zentra
---
 pkgs/by-name/ze/zentra/package.nix | 66 ++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ze/zentra/package.nix

diff --git a/pkgs/by-name/ze/zentra/package.nix b/pkgs/by-name/ze/zentra/package.nix
new file mode 100644
index 000000000000..20be5754bf95
--- /dev/null
+++ b/pkgs/by-name/ze/zentra/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  dbus,
+  fetchFromGitHub,
+  gitMinimal,
+  makeWrapper,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zentra";
+  version = "0.15.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "johannus22";
+    repo = "zentra";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yVQmpFYNE/AQ9uETRfmHA3b19TEf7+gxGM4yQBfGisc=";
+  };
+
+  cargoHash = "sha256-0q2aWcwBiGNormTaT0KfsfN1xI1+8SmnBO8HLjj4vAc=";
+
+  nativeBuildInputs = [
+    gitMinimal
+    makeWrapper
+    pkg-config
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = [
+    dbus
+    openssl
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  postFixup = ''
+    wrapProgram $out/bin/zentra --prefix PATH : ${lib.makeBinPath [ gitMinimal ]}
+  '';
+
+  checkFlagsArray = [
+    # Some details are missing for these tests
+    "--skip=incremental::detect::tests::compute_change_set_git_includes_committed_and_dirty"
+    "--skip=incremental::detect::tests::working_tree_changes_includes_non_ascii_filename"
+    "--skip=incremental::detect::tests::working_tree_changes_lists_modified_and_untracked"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI agent harness tool designed to assist with SAST and DAST";
+    homepage = "https://github.com/johannus22/zentra";
+    changelog = "https://github.com/johannus22/zentra/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "zentra";
+  };
+})
