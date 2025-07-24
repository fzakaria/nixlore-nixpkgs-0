From: "Alexei Pastuchov" <info@maximka.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ionosctl: init at v6.9.0
Date: Thu, 24 Jul 2025 17:37:14 +0000
Message-ID: <428115.patch.a234c70cbaa8@nixpkgs.nixlore.dev>
In-Reply-To: <428115@nixpkgs.nixlore.dev>
References: <428115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428115/commits/a234c70cbaa8d64cb3d578bb94d943a7998f462a
X-GitHub-Login: p-alik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A CLI tool for management of Ionos Cloud resources

Signed-off-by: Alexei Pastuchov <info@maximka.de>
---
 pkgs/by-name/io/ionosctl/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/io/ionosctl/package.nix

diff --git a/pkgs/by-name/io/ionosctl/package.nix b/pkgs/by-name/io/ionosctl/package.nix
new file mode 100644
index 000000000000..26848640d5a2
--- /dev/null
+++ b/pkgs/by-name/io/ionosctl/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "ionosctl";
+  version = "6.9.0";
+
+  src = fetchFromGitHub {
+    owner = "ionos-cloud";
+    repo = "ionosctl";
+    tag = "v${version}";
+    hash = "sha256-x1JxLjsk3L30UI95rrn+M9v9QxMLRkWGr1P9Jq6BPyE=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/ionos-cloud/ionosctl/v6/internal/version.Version=${version}"
+  ];
+
+  meta = {
+    description = "CLI tool to manage your IONOS Cloud resources";
+    homepage = "https://github.com/ionos-cloud/ionosctl";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.p-alik ];
+    mainProgram = "ionosctl";
+    platforms = lib.platforms.unix;
+  };
+}
