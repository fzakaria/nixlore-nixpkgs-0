From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-config-doctor: init at 0.3.8
Date: Wed, 22 Oct 2025 18:49:29 +0000
Message-ID: <454638.patch.dfe229410ad9@nixpkgs.nixlore.dev>
In-Reply-To: <454638@nixpkgs.nixlore.dev>
References: <454638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454638/commits/dfe229410ad9f42139d792148fb7aeee70afe396
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ku/kubectl-config-doctor/package.nix      | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-config-doctor/package.nix

diff --git a/pkgs/by-name/ku/kubectl-config-doctor/package.nix b/pkgs/by-name/ku/kubectl-config-doctor/package.nix
new file mode 100644
index 000000000000..2da6376129d1
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-config-doctor/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kubectl-config-doctor";
+  version = "0.3.8";
+
+  src = fetchFromGitHub {
+    owner = "aptakube";
+    repo = "kubectl-config-doctor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I4BRpNzQI7WM4JWhPZlGpMLR6XyIYNNdZXt0UMAO0oo=";
+  };
+
+  cargoHash = "sha256-A7MNMX8cpBxgT2rKHs4ySzkpQTn96nX3f+wkEAg2P/E=";
+
+  doCheck = false; # Package has no tests
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Kubectl plugin to validate and test kubeconfigs";
+    homepage = "https://github.com/aptakube/kubectl-config-doctor";
+    changelog = "https://github.com/aptakube/kubectl-config-doctor/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "kubectl-config-doctor";
+  };
+})
