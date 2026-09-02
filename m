From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rwx: init at 1.0.6
Date: Wed, 02 Sep 2026 18:51:53 +0000
Message-ID: <559241.patch.c0320117bbaa@nixpkgs.nixlore.dev>
In-Reply-To: <559241@nixpkgs.nixlore.dev>
References: <559241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559241/commits/c0320117bbaa7237a399a1196a49ebda575af00c
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vncsmnl/rwx

Assisted-by: nix-init
---
 pkgs/by-name/rw/rwx/package.nix | 36 +++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/rw/rwx/package.nix

diff --git a/pkgs/by-name/rw/rwx/package.nix b/pkgs/by-name/rw/rwx/package.nix
new file mode 100644
index 000000000000..e318eabdc5a2
--- /dev/null
+++ b/pkgs/by-name/rw/rwx/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rwx";
+  version = "1.0.6";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vncsmnl";
+    repo = "rwx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-68940nad2tdWJF8mBGa55GVd/Jap0hu4Mq8zDUYE30Q=";
+  };
+
+  cargoHash = "sha256-WLB/TEeM8Z3E6AiC8dmJa1Wtax6tN7l72U3zcFSSLb4=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Interactive Unix file permissions and ownership TUI manager built in Rust with Ratatui and crossterm";
+    homepage = "https://github.com/vncsmnl/rwx";
+    changelog = "https://github.com/vncsmnl/rwx/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "rwx";
+  };
+})
