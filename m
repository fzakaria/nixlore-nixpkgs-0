From: "Alin" <alin@alin.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dirstat-rs: init at 0.3.7
Date: Thu, 24 Sep 2026 11:04:51 +0000
Message-ID: <566482.patch.8812395d93f6@nixpkgs.nixlore.dev>
In-Reply-To: <566482@nixpkgs.nixlore.dev>
References: <566482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566482/commits/8812395d93f696eba651655b6c04f5ff3e1a557a
X-GitHub-Login: alinnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dirstat-rs/package.nix | 39 ++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/di/dirstat-rs/package.nix

diff --git a/pkgs/by-name/di/dirstat-rs/package.nix b/pkgs/by-name/di/dirstat-rs/package.nix
new file mode 100644
index 000000000000..16ef88001e96
--- /dev/null
+++ b/pkgs/by-name/di/dirstat-rs/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dirstat-rs";
+  version = "0.3.7";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "scullionw";
+    repo = "dirstat-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gDIUYhc+GWbQsn5DihnBJdOJ45zdwm24J2ZD2jEwGyE=";
+  };
+
+  cargoHash = "sha256-SdxTiIrsK3U4mcrcilOhMkkp12yEUkWlXmlT+C75dZw=";
+
+  passthru.updateScript = nix-update-script { };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  meta = {
+    description = "Disk usage CLI";
+    homepage = "https://github.com/scullionw/dirstat-rs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ alinnow ];
+    mainProgram = "ds";
+    platforms = with lib.platforms; unix ++ windows;
+  };
+})
