From: "nanashi0x74" <rian.lindenberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dirlock: init at 0.0.1
Date: Wed, 16 Sep 2026 21:18:48 +0000
Message-ID: <564027.patch.396ed8227f5f@nixpkgs.nixlore.dev>
In-Reply-To: <564027@nixpkgs.nixlore.dev>
References: <564027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564027/commits/396ed8227f5fd5c0800d72a43f50f37d8099368f
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dirlock/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/di/dirlock/package.nix

diff --git a/pkgs/by-name/di/dirlock/package.nix b/pkgs/by-name/di/dirlock/package.nix
new file mode 100644
index 000000000000..2dcac3a8f859
--- /dev/null
+++ b/pkgs/by-name/di/dirlock/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  pkg-config,
+  openssl,
+  nix-update-script,
+  systemdLibs,
+  pam,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dirlock";
+  version = "0-unstable-2026-09-16";
+  __structuredAttrs = true;
+  doCheck = false; # tests are impure, need at least: root or fakeroot,fs to run tests against, env vars
+
+  src = fetchFromGitLab {
+    domain = "gitlab.steamos.cloud";
+    owner = "holo";
+    repo = "dirlock";
+    rev = "3a795b2516cbd78acd3ca28fa94a55220511558c";
+    hash = "sha256-HyW8TZiW5xohFBHUkwvAf0ONVopcds7cT5sEh1/Mnbs=";
+  };
+
+  cargoHash = "sha256-IVJqpPYODcFo4f/fVJUrOuKmWB9IsLJH4a56l/i3x0Y=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    systemdLibs
+    pam
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for managing encrypted directories using the Linux kernel's fscrypt API.";
+    homepage = "https://gitlab.steamos.cloud/holo/dirlock";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nanashi ];
+    mainProgram = "dirlock";
+  };
+})
