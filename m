From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-keystore: init at 1.2.0
Date: Mon, 24 Aug 2026 08:47:51 +0000
Message-ID: <555988.patch.21061a4bed87@nixpkgs.nixlore.dev>
In-Reply-To: <555988@nixpkgs.nixlore.dev>
References: <555988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555988/commits/21061a4bed87cc3eec295efe093c4ae33adc951f
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ag/age-plugin-keystore/package.nix        | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ag/age-plugin-keystore/package.nix

diff --git a/pkgs/by-name/ag/age-plugin-keystore/package.nix b/pkgs/by-name/ag/age-plugin-keystore/package.nix
new file mode 100644
index 000000000000..4237d559298b
--- /dev/null
+++ b/pkgs/by-name/ag/age-plugin-keystore/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "age-plugin-keystore";
+  version = "1.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "arouene";
+    repo = "age-plugin-keystore";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-op9gJPfYSwaLyq6UpnKtu7MqBVtPMPnJBvZTibqG+p8=";
+  };
+
+  vendorHash = "sha256-+RwWLDqnSOv5/lBa89jbWQq+BcFHxP5to5/zVfYt1fs=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  env = {
+    CGO_ENABLED = "0";
+  };
+
+  # Tests need dbus and a secret service
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Age plugin that stores X25519 or PQ Hybrid private keys in Linux Keyrings using the Secret Service D-Bus API";
+    homepage = "https://github.com/arouene/age-plugin-keystore";
+    changelog = "https://github.com/arouene/age-plugin-keystore/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ marie ];
+    mainProgram = "age-plugin-keystore";
+  };
+})
