From: "Yifei Huang" <huangyifei@agora.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mcp-language-server: init at 0.1.1
Date: Fri, 23 Jan 2026 05:27:57 +0000
Message-ID: <482929.patch.404daf6a437d@nixpkgs.nixlore.dev>
In-Reply-To: <482929@nixpkgs.nixlore.dev>
References: <482929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482929/commits/404daf6a437da0927ee9f71faf0da6ec4edb7d36
X-GitHub-Login: yaoshiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mc/mcp-language-server/package.nix        | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-language-server/package.nix

diff --git a/pkgs/by-name/mc/mcp-language-server/package.nix b/pkgs/by-name/mc/mcp-language-server/package.nix
new file mode 100644
index 000000000000..66d3bfe98d0c
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-language-server/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule rec {
+  pname = "mcp-language-server";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "isaacphi";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-T0wuPSShJqVW+CcQHQuZnh3JOwqUxAKv1OCHwZMr7KM=";
+  };
+
+  subPackages = [ "." ];
+
+  proxyVendor = true;
+
+  vendorHash = "sha256-niDJB3QhZjz9qIGSjUEcghRpEbPUgsSuK52ncZ21DS8=";
+
+  meta = with lib; {
+    description = "Model Context Protocol server to interact with language servers";
+    license = licenses.bsd3;
+    homepage = "https://github.com/isaacphi/mcp-language-server";
+    mainProgram = "mcp-language-server";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      fayash
+    ];
+  };
+}
