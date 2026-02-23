From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaml-schema-router: init at 0.2.0
Date: Mon, 23 Feb 2026 18:34:26 +0000
Message-ID: <493403.patch.41897c023f46@nixpkgs.nixlore.dev>
In-Reply-To: <493403@nixpkgs.nixlore.dev>
References: <493403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493403/commits/41897c023f464cdcfb8ae1ec9db8b1d07ab3a1ee
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ya/yaml-schema-router/package.nix | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ya/yaml-schema-router/package.nix

diff --git a/pkgs/by-name/ya/yaml-schema-router/package.nix b/pkgs/by-name/ya/yaml-schema-router/package.nix
new file mode 100644
index 000000000000..b119eeafd653
--- /dev/null
+++ b/pkgs/by-name/ya/yaml-schema-router/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "yaml-schema-router";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "traiproject";
+    repo = "yaml-schema-router";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GFe5NPW8nxv+bQsG5G26WCf2Z6qrW1WAZBMWFZD8MFI=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Content-based JSON schema routing for yaml-language-server";
+    homepage = "https://github.com/traiproject/yaml-schema-router";
+    changelog = "https://github.com/traiproject/yaml-schema-router/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "yaml-schema-router";
+  };
+})
