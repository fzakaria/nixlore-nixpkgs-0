From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] free5gc-smf: init at 1.4.3
Date: Sun, 26 Apr 2026 20:51:16 +0000
Message-ID: <513782.patch.6c698bd4dfef@nixpkgs.nixlore.dev>
In-Reply-To: <513782@nixpkgs.nixlore.dev>
References: <513782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513782/commits/6c698bd4dfef44333b996e500e7702bbf18a2eda
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-smf/package.nix | 46 +++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/fr/free5gc-smf/package.nix

diff --git a/pkgs/by-name/fr/free5gc-smf/package.nix b/pkgs/by-name/fr/free5gc-smf/package.nix
new file mode 100644
index 000000000000..5b23f42b5bf3
--- /dev/null
+++ b/pkgs/by-name/fr/free5gc-smf/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "free5gc-smf";
+  version = "1.4.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "free5gc";
+    repo = "smf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-V5Z0AZMloCRgsCI0j8j9dnb2a+gKhu3M29Po3wY0RMk=";
+  };
+
+  vendorHash = "sha256-8sVuhlLN00TxTaQFtETvsuAIoW3yjy/CBGF4PQp2XQ4=";
+
+  ldflags = [
+    "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv -v $out/bin/cmd $out/bin/free5gc-smf
+  '';
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "irrelevant"; # has no version flag, empty string didn't work
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open source 5G core network based on 3GPP R15";
+    homepage = "https://free5gc.org/";
+    changelog = "https://github.com/free5gc/smf/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.linux;
+    mainProgram = "free5gc-smf";
+  };
+})
