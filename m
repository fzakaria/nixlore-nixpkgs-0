From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifchange: init at 0.3.3
Date: Thu, 03 Dec 2026 08:36:19 +0000
Message-ID: <596982.patch.ae792d6960dc@nixpkgs.nixlore.dev>
In-Reply-To: <596982@nixpkgs.nixlore.dev>
References: <596982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596982/commits/ae792d6960dcde839222b38600dea4ec84eb0ca7
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/slnc/ifchange

Assisted-by: nix-init
---
 pkgs/by-name/if/ifchange/package.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/if/ifchange/package.nix

diff --git a/pkgs/by-name/if/ifchange/package.nix b/pkgs/by-name/if/ifchange/package.nix
new file mode 100644
index 000000000000..09923b6c1b83
--- /dev/null
+++ b/pkgs/by-name/if/ifchange/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ifchange";
+  version = "0.3.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "slnc";
+    repo = "ifchange";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sexhTBNbI7qQ75IyB9q+w8clPVCONHeDUOkSazuqk00=";
+  };
+
+  cargoHash = "sha256-Y+9uu9auLEjxe/EcJ37j9mE1lte11hpM5z2i2aq/Zas=";
+
+  checkFlags = [
+    # Assumes tests run from a Git checkout; fetchFromGitHub strips .git.
+    "--skip=engine::resolve::tests::find_repo_root_accepts_relative_start"
+    # Requires the test fixtures, which are not included in the release tarball.
+    "--skip=introducing_ifchange_does_not_require_target_change"
+  ];
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Enforce atomic cross-file changes via LINT.IfChange / LINT.ThenChange directives";
+    homepage = "https://github.com/slnc/ifchange";
+    changelog = "https://github.com/slnc/ifchange/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "ifchange";
+  };
+})
