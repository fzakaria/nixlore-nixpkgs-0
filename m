From: "Ian Macalinao" <github@igm.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogcli: init at 0.11.0
Date: Sun, 01 Mar 2026 05:00:02 +0000
Message-ID: <495431.patch.19ea16891857@nixpkgs.nixlore.dev>
In-Reply-To: <495431@nixpkgs.nixlore.dev>
References: <495431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495431/commits/19ea1689185753ff0f61f1dbad3f0a3dd647ae8c
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gogcli/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/go/gogcli/package.nix

diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
new file mode 100644
index 000000000000..5d7d9c06b5d6
--- /dev/null
+++ b/pkgs/by-name/go/gogcli/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gogcli";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "steipete";
+    repo = "gogcli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hJU40ysjRx4p9SWGmbhhpToYCpk3DcMAWCnKqxHRmh0=";
+  };
+
+  vendorHash = "sha256-WGRlv3UsK3SVBQySD7uZ8+FiRl03p0rzjBm9Se1iITs=";
+
+  subPackages = [ "cmd/gog" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/steipete/gogcli/internal/cmd.version=v${finalAttrs.version}"
+    "-X github.com/steipete/gogcli/internal/cmd.commit=${finalAttrs.src.rev}"
+    "-X github.com/steipete/gogcli/internal/cmd.date=1970-01-01T00:00:00Z"
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "gog --version";
+    version = "v${finalAttrs.version}";
+  };
+
+  meta = {
+    description = "CLI tool for interacting with Google APIs (Gmail, Calendar, Drive, and more)";
+    homepage = "https://github.com/steipete/gogcli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ macalinao ];
+    mainProgram = "gog";
+  };
+})
