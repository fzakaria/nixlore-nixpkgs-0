From: "Tyler Cook" <10459406+cilki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] disktest: init at 2.1.0
Date: Sun, 04 Jan 2026 15:00:08 +0000
Message-ID: <476870.patch.11f9d1079a2a@nixpkgs.nixlore.dev>
In-Reply-To: <476870@nixpkgs.nixlore.dev>
References: <476870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476870/commits/11f9d1079a2a6d00e5e3faa069b8eabe283bc04e
X-GitHub-Login: cilki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/disktest/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/di/disktest/package.nix

diff --git a/pkgs/by-name/di/disktest/package.nix b/pkgs/by-name/di/disktest/package.nix
new file mode 100644
index 000000000000..ebe4725d6e04
--- /dev/null
+++ b/pkgs/by-name/di/disktest/package.nix
@@ -0,0 +1,40 @@
+{
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "disktest";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "mbuesch";
+    repo = "disktest";
+    tag = "disktest-${finalAttrs.version}";
+    hash = "sha256-PjY0m56OjXGHEVMIvEJhlhPebCcehQNcyrYhjgRqmQ8=";
+  };
+
+  cargoHash = "sha256-TSzvmvAE3iurb4LGvoiibYim+qOOvOo8UJZjRHtFsnU=";
+
+  buildAndTestSubdir = "disktest";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "disktest";
+    description = "Solid State Disk (SSD), USB Stick, SD-Card, Hard Disk (HDD) tester";
+    homepage = "https://github.com/mbuesch/disktest";
+    license = [
+      lib.licenses.mit # or
+      lib.licenses.asl20
+    ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ cilki ];
+  };
+})
