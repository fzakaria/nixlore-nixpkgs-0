From: "Conner Ohnesorge" <cohnesorge@cottinghambutler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] khronoscope: init at 0-unstable-2025-02-25
Date: Wed, 22 Jul 2026 00:37:09 +0000
Message-ID: <544391.patch.72f1280eafb2@nixpkgs.nixlore.dev>
In-Reply-To: <544391@nixpkgs.nixlore.dev>
References: <544391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544391/commits/72f1280eafb2dc7c9138d08768b501df35306556
X-GitHub-Login: connerohnesorge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kh/khronoscope/package.nix | 46 +++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/kh/khronoscope/package.nix

diff --git a/pkgs/by-name/kh/khronoscope/package.nix b/pkgs/by-name/kh/khronoscope/package.nix
new file mode 100644
index 000000000000..4555436f58ab
--- /dev/null
+++ b/pkgs/by-name/kh/khronoscope/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "khronoscope";
+  version = "0-unstable-2025-02-25";
+
+  src = fetchFromGitHub {
+    owner = "hoyle1974";
+    repo = "khronoscope";
+    rev = "052eaa23101df6f1f68d049dbdfc4a75e92a2c6e";
+    hash = "sha256-D9juPK09SGqbHJkA6QBEVXi/BiH0eGV69JyeZrTm78A=";
+  };
+
+  vendorHash = "sha256-rBjAuxsQwCBNcY8ydOI7/X/mSm6UARwR+dF2F/YVyWw=";
+
+  subPackages = [ "cmd/khronoscope" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch=main" ];
+  };
+
+  meta = {
+    description = "Kubernetes cluster inspector that lets you rewind through cluster history";
+    longDescription = ''
+      Khronoscope is a Kubernetes cluster inspection tool inspired by k9s that
+      records resource changes as your cluster runs and lets you rewind through
+      its history with VCR-style controls. Supported resources include
+      ConfigMaps, DaemonSets, Deployments, Namespaces, Nodes, PersistentVolumes,
+      Pods, ReplicaSets, Secrets, and Services.
+    '';
+    homepage = "https://github.com/hoyle1974/khronoscope";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ connerohnesorge ];
+    mainProgram = "khronoscope";
+  };
+})
