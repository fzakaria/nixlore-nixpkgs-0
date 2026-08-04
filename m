From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kpx: init at 1.13.0
Date: Tue, 04 Aug 2026 15:57:24 +0000
Message-ID: <549186.patch.ba13b6bcd0dc@nixpkgs.nixlore.dev>
In-Reply-To: <549186@nixpkgs.nixlore.dev>
References: <549186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549186/commits/ba13b6bcd0dca6ad11e6ce82ca7bbabbded35024
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kerberos proxy with dynamic proxy selection

https://github.com/momiji/kpx
---
 pkgs/by-name/kp/kpx/package.nix | 52 +++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/kp/kpx/package.nix

diff --git a/pkgs/by-name/kp/kpx/package.nix b/pkgs/by-name/kp/kpx/package.nix
new file mode 100644
index 000000000000..fdada6f07c57
--- /dev/null
+++ b/pkgs/by-name/kp/kpx/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kpx";
+  version = "1.13.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "momiji";
+    repo = "kpx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-D5SfWE/58L9G2miwx+hmcGCTCq6kHMOEnZ/4z0bMVzs=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "cli" ];
+
+  ldflags = [
+    "-s"
+    "-X=github.com/momiji/kpx.AppVersion=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  # Tests are container-based
+  doCheck = false;
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/kpx
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Kerberos proxy with dynamic proxy selection";
+    homepage = "https://github.com/momiji/kpx";
+    changelog = "https://github.com/momiji/kpx/blob/${finalAttrs.src.rev}/CHANGELOG_old.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "kpx";
+  };
+})
