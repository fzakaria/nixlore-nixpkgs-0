From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phonopaper-cli: init at 0.1.0
Date: Thu, 16 Apr 2026 13:46:38 +0000
Message-ID: <510595.patch.1b689131cb2a@nixpkgs.nixlore.dev>
In-Reply-To: <510595@nixpkgs.nixlore.dev>
References: <510595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510595/commits/1b689131cb2a04b72c5d29f01cd6449d8b23e170
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phonopaper-cli/package.nix | 42 ++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ph/phonopaper-cli/package.nix

diff --git a/pkgs/by-name/ph/phonopaper-cli/package.nix b/pkgs/by-name/ph/phonopaper-cli/package.nix
new file mode 100644
index 000000000000..520c8aa4e37b
--- /dev/null
+++ b/pkgs/by-name/ph/phonopaper-cli/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "phonopaper-cli";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "evenfurther";
+    repo = "phonopaper-rs";
+    tag = "${pname}-v${version}";
+    hash = "sha256-nJmlNNK2cDtw6ixLEQhZSYJh19wjFTUbMzmCecPPQS0=";
+  };
+
+  cargoHash = "sha256-NPa5HKEvydD1b2rmyQOKtL7w2jHOqT2QTUULwPnJUw4=";
+
+  doCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Encode and decode audio in the PhonoPaper format";
+    homepage = "https://github.com/evenfurther/phonopaper-rs";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ samueltardieu ];
+    mainProgram = "phonopaper";
+  };
+}
