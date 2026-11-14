From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meles: init at 0.4.1
Date: Sat, 14 Nov 2026 12:06:17 +0000
Message-ID: <588105.patch.a6750600f49f@nixpkgs.nixlore.dev>
In-Reply-To: <588105@nixpkgs.nixlore.dev>
References: <588105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588105/commits/a6750600f49f7220578030dc48cf586544cf2cb1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Malware scanner for container images: daemonless, layer-aware,
ClamAV and YARA

https://github.com/movray/meles
---
 pkgs/by-name/me/meles/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/me/meles/package.nix

diff --git a/pkgs/by-name/me/meles/package.nix b/pkgs/by-name/me/meles/package.nix
new file mode 100644
index 000000000000..7d27088ab151
--- /dev/null
+++ b/pkgs/by-name/me/meles/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "meles";
+  version = "0.4.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "movray";
+    repo = "meles";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DIHK+JtzAZTJyTg5OrHVgd48qv9Z95DvK2p8jBQHvUg=";
+  };
+
+  vendorHash = "sha256-4YtBSkpZq5gTbaiV1te7WVyHWLRibK7e4YZAoNlHUaY=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "version" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Malware scanner for container images: daemonless, layer-aware, ClamAV and YARA";
+    homepage = "https://github.com/movray/meles";
+    changelog = "https://github.com/movray/meles/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "meles";
+  };
+})
