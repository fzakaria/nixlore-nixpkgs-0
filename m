From: "Louis Orleans" <louis@orleans.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-mcp-server: init at 0.0.60
Date: Thu, 23 Apr 2026 22:44:02 +0000
Message-ID: <512939.patch.1161c24a5e17@nixpkgs.nixlore.dev>
In-Reply-To: <512939@nixpkgs.nixlore.dev>
References: <512939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512939/commits/1161c24a5e175ddec62c47cce1d45414113243e7
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ku/kubernetes-mcp-server/package.nix      | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubernetes-mcp-server/package.nix

diff --git a/pkgs/by-name/ku/kubernetes-mcp-server/package.nix b/pkgs/by-name/ku/kubernetes-mcp-server/package.nix
new file mode 100644
index 000000000000..618e086f41b3
--- /dev/null
+++ b/pkgs/by-name/ku/kubernetes-mcp-server/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kubernetes-mcp-server";
+  version = "0.0.60";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = "kubernetes-mcp-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-btFtMO0+cIJ44cHMYLUrYMpamBhuiLgxCf8gzEXYCHs=";
+  };
+
+  vendorHash = "sha256-JlbkmVa1CbfybU2554p0yuf1NsSqx3ZohZCcWpoFWgo=";
+
+  subPackages = [ "cmd/kubernetes-mcp-server" ];
+
+  meta = {
+    description = "Model Context Protocol server for Kubernetes and OpenShift";
+    homepage = "https://github.com/containers/kubernetes-mcp-server";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dudeofawesome ];
+    platforms = lib.platforms.unix;
+    mainProgram = "kubernetes-mcp-server";
+  };
+})
