From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-rabbitmq: init at 2.20.0
Date: Sun, 04 Jan 2026 16:56:13 +0000
Message-ID: <476900.patch.6ea37ef49f8e@nixpkgs.nixlore.dev>
In-Reply-To: <476900@nixpkgs.nixlore.dev>
References: <476900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476900/commits/6ea37ef49f8e91c1ae3605696abe4667fc6b9aca
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-rabbitmq/package.nix | 39 ++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-rabbitmq/package.nix

diff --git a/pkgs/by-name/ku/kubectl-rabbitmq/package.nix b/pkgs/by-name/ku/kubectl-rabbitmq/package.nix
new file mode 100644
index 000000000000..f64018d6c49f
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-rabbitmq/package.nix
@@ -0,0 +1,39 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kubectl-rabbitmq";
+  version = "2.20.0";
+
+  src = fetchFromGitHub {
+    owner = "rabbitmq";
+    repo = "cluster-operator";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-anJZy0XUEJ0j912g7+ltq2bMVE/KPpyBWuh7AqGgx30=";
+  };
+
+  modRoot = "kubectl-rabbitmq";
+
+  vendorHash = "sha256-UnZ47TUarqZNYrvpfNJy5tm9Yq5/eFrkMSLRqjqM9PU=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.pluginVersion=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "RabbitMQ Cluster Operator Plugin for kubectl";
+    homepage = "https://github.com/rabbitmq/cluster-operator";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ surfaceflinger ];
+    mainProgram = "kubectl-rabbitmq";
+    platforms = lib.platforms.all;
+  };
+})
