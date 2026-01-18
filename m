From: "Vincent Bernat" <vincent@bernat.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttl: init at 0.13.0
Date: Sun, 18 Jan 2026 13:44:48 +0000
Message-ID: <481313.patch.d3be39d92c00@nixpkgs.nixlore.dev>
In-Reply-To: <481313@nixpkgs.nixlore.dev>
References: <481313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481313/commits/d3be39d92c0025083437ecce2dfd4c2a53eceeb2
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttl/package.nix | 57 +++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/tt/ttl/package.nix

diff --git a/pkgs/by-name/tt/ttl/package.nix b/pkgs/by-name/tt/ttl/package.nix
new file mode 100644
index 000000000000..9b3d1c22c956
--- /dev/null
+++ b/pkgs/by-name/tt/ttl/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ttl";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "lance0";
+    repo = "ttl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cHiAIWUewdUwV9PO1He2V/+FML8XSVJOlyp+J+tdB24=";
+  };
+
+  cargoHash = "sha256-6TehH3p9ikt1lx7p2Y2jM/21gASk8Taqoe/2bBfFs94=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  postInstall = ''
+    installShellCompletion --cmd ttl \
+      --bash <($out/bin/ttl --completions bash) \
+      --fish <($out/bin/ttl --completions fish) \
+      --zsh <($out/bin/ttl --completions zsh)
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Modern traceroute/mtr-style TUI";
+    longDescription = ''
+      ttl provides a live traceroute interface that can trace multiple targets,
+      detect ECMP paths, run PMTUD, export JSON/CSV reports, and optionally
+      enrich hop data with DNS, ASN, geolocation, and PeeringDB information.
+    '';
+    mainProgram = "ttl";
+    homepage = "https://github.com/lance0/ttl";
+    changelog = "https://github.com/lance0/ttl/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ vincentbernat ];
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    platforms = lib.platforms.all;
+  };
+})
