From: "y3" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glance-agent: init at 0.1.0
Date: Wed, 30 Sep 2026 07:55:39 +0000
Message-ID: <568524.patch.c1008018a988@nixpkgs.nixlore.dev>
In-Reply-To: <568524@nixpkgs.nixlore.dev>
References: <568524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568524/commits/c1008018a98849283c8b1ea51b80517dac96693f
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glance-agent/package.nix | 33 ++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/gl/glance-agent/package.nix

diff --git a/pkgs/by-name/gl/glance-agent/package.nix b/pkgs/by-name/gl/glance-agent/package.nix
new file mode 100644
index 000000000000..cc3de3194337
--- /dev/null
+++ b/pkgs/by-name/gl/glance-agent/package.nix
@@ -0,0 +1,33 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule (finalAttrs: {
+  pname = "glance-agent";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "glanceapp";
+    repo = "agent";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eNhOelHR3EB3RWWMe7fG6vklgADX7XFy6QMI4Lfr8oM=";
+  };
+
+  vendorHash = "sha256-vjcyZctfgnAhzFEF0c+GhtWQqa4gVvLLj0E3sCLS0RE=";
+
+  ldflags = [
+    "-s"
+    "-X github.com/glanceapp/agent/internal/agent.buildVersion=${finalAttrs.version}"
+  ];
+
+  meta = {
+    homepage = "https://github.com/glanceapp/agent";
+    description = "Lightweight service that exposes system metrics via an HTTP API";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "agent";
+    maintainers = with lib.maintainers; [ yarn ];
+  };
+})
