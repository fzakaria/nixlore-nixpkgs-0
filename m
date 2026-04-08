From: "Jocelyn Thode" <jocelyn@thode.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] score-k8s: Init at 0.10.4
Date: Wed, 08 Apr 2026 11:21:46 +0000
Message-ID: <507863.patch.add2c97ba081@nixpkgs.nixlore.dev>
In-Reply-To: <507863@nixpkgs.nixlore.dev>
References: <507863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507863/commits/add2c97ba08161a40258372880e22fc3d3b4d9b5
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/score-k8s/package.nix | 39 +++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/sc/score-k8s/package.nix

diff --git a/pkgs/by-name/sc/score-k8s/package.nix b/pkgs/by-name/sc/score-k8s/package.nix
new file mode 100644
index 000000000000..8d895b9c3c66
--- /dev/null
+++ b/pkgs/by-name/sc/score-k8s/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGo126Module,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGo126Module (finalAttrs: {
+  pname = "score-k8s";
+  version = "0.10.4";
+
+  src = fetchFromGitHub {
+    owner = "score-spec";
+    repo = "score-k8s";
+    tag = finalAttrs.version;
+    hash = "sha256-6kMJMRrnzChApigwM7OkxRZR1I2tZ6Fo7ePwH+JHUzE=";
+  };
+
+  vendorHash = "sha256-boqD3OhqdGe1QSGg0oKdgcQPZyI5Ec4Iq2xEbpw8SqI=";
+
+  subPackages = [ "cmd/score-k8s" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/score-spec/score-k8s/internal/version.Version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "CLI to generate Kubernetes manifests from Score specs";
+    homepage = "https://github.com/score-spec/score-k8s";
+    changelog = "https://github.com/score-spec/score-k8s/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "score-k8s";
+    maintainers = with lib.maintainers; [ jocelynthode ];
+  };
+
+  passthru.updateScript = nix-update-script { };
+})
