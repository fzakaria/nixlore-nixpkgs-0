From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-addr2line: init at 0.25.0
Date: Tue, 05 Aug 2025 16:21:53 +0000
Message-ID: <431216.patch.07b697da7f30@nixpkgs.nixlore.dev>
In-Reply-To: <431216@nixpkgs.nixlore.dev>
References: <431216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431216/commits/07b697da7f300875735cec4184aa488b15232f60
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-addr2line/package.nix | 39 ++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ru/rust-addr2line/package.nix

diff --git a/pkgs/by-name/ru/rust-addr2line/package.nix b/pkgs/by-name/ru/rust-addr2line/package.nix
new file mode 100644
index 000000000000..7017045781a8
--- /dev/null
+++ b/pkgs/by-name/ru/rust-addr2line/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rust-addr2line";
+  version = "0.25.0";
+
+  src = fetchFromGitHub {
+    owner = "gimli-rs";
+    repo = "addr2line";
+    tag = version;
+    hash = "sha256-1kjFrDHfvGdU5FfSaLE+EFN83XjF0iSpydwsucjV7NQ=";
+  };
+
+  cargoBuildFlags = "--bin addr2line --features bin";
+
+  cargoHash = "sha256-IJ+hZ36QL5Awq4vI+ajTTHwbRU4paG+bnB/TZU9bCCk=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cross-platform `addr2line` clone written in Rust, using `gimli`";
+    homepage = "https://github.com/gimli-rs/addr2line";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = [ lib.maintainers.axka ];
+    mainProgram = "addr2line";
+  };
+}
