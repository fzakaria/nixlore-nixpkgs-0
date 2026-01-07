From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scriptty: init at 0.1.0
Date: Wed, 07 Jan 2026 21:22:24 +0000
Message-ID: <477871.patch.8bae2394f068@nixpkgs.nixlore.dev>
In-Reply-To: <477871@nixpkgs.nixlore.dev>
References: <477871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477871/commits/8bae2394f068e51a4e7bed9d312d7777bd31dc34
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scriptty/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/sc/scriptty/package.nix

diff --git a/pkgs/by-name/sc/scriptty/package.nix b/pkgs/by-name/sc/scriptty/package.nix
new file mode 100644
index 000000000000..f5b0b19ce7c7
--- /dev/null
+++ b/pkgs/by-name/sc/scriptty/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "scriptty";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "justpresident";
+    repo = "scriptty";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7ZjQT0XUoyc1Q2ZOI8hxnNABgFH+W79EF6JHYZ5k6Ko=";
+  };
+
+  cargoHash = "sha256-4ie8e9R4RcVOxEpPyhT/WYUnd0UUK9D5lWGIMuKslCA=";
+
+  # Tests require a TTY to run
+  doCheck = false;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Terminal Proxy Demo Engine";
+    homepage = "https://github.com/justpresident/scriptty";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "scriptty";
+  };
+})
