From: "gbhu753" <gbhu753@aucklanduni.ac.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] modctl: init at 0.2.2
Date: Wed, 24 Jun 2026 13:26:19 +0000
Message-ID: <534946.patch.860aca60fd9f@nixpkgs.nixlore.dev>
In-Reply-To: <534946@nixpkgs.nixlore.dev>
References: <534946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534946/commits/860aca60fd9f6eb7f7c254783ed08a92b165a27f
X-GitHub-Login: GBHU753
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modctl/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/mo/modctl/package.nix

diff --git a/pkgs/by-name/mo/modctl/package.nix b/pkgs/by-name/mo/modctl/package.nix
new file mode 100644
index 000000000000..cc7225ebe2dc
--- /dev/null
+++ b/pkgs/by-name/mo/modctl/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  __structuredAttrs = true;
+  pname = "modctl";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "modelpack";
+    repo = "modctl";
+    rev = "v${version}";
+    hash = "sha256-A7s2jM+hR5WgeiWzPjjfS/AJy35x6kzewIucz713zLc=";
+  };
+
+  vendorHash = "sha256-S1ygAZO3bTFi/3pwmNYE7P/Vqg7AVHpH5YRJ3yzzvyo=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/modelpack/modctl/pkg/version.GitVersion=v${version}"
+  ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/modctl --help > /dev/null
+    $out/bin/modctl version 2>&1 | grep -q "v${version}"
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "CLI tool for managing OCI model artifacts based on Model Spec";
+    homepage = "https://github.com/modelpack/modctl";
+    changelog = "https://github.com/modelpack/modctl/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ gbhu753 ];
+    mainProgram = "modctl";
+  };
+}
