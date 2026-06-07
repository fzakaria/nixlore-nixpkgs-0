From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peirates: init at 1.29a
Date: Sun, 07 Jun 2026 09:49:53 +0000
Message-ID: <529087.patch.1cc0e5c21810@nixpkgs.nixlore.dev>
In-Reply-To: <529087@nixpkgs.nixlore.dev>
References: <529087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529087/commits/1cc0e5c2181091cae756deb529a6bcd992d9125d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kubernetes Penetration Testing tool

https://github.com/inguardians/peirates
---
 pkgs/by-name/pe/peirates/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/pe/peirates/package.nix

diff --git a/pkgs/by-name/pe/peirates/package.nix b/pkgs/by-name/pe/peirates/package.nix
new file mode 100644
index 000000000000..d73beebe21cd
--- /dev/null
+++ b/pkgs/by-name/pe/peirates/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "peirates";
+  version = "1.29a";
+
+  src = fetchFromGitHub {
+    owner = "inguardians";
+    repo = "peirates";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VSb0l1yLFl5dZQn0Pb0HWLbeFiTUhZQBsJcjmrt4C7g=";
+  };
+
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-QwESK8ZTlb0boI+PCvoXYbVG6a47Ws1k8nrc7yQWPtE=";
+
+  proxyVendor = true;
+
+  preBuild = ''
+    export GOFLAGS="$GOFLAGS -mod=mod"
+  '';
+
+  ldflags = [ "-s" ];
+
+  meta = {
+    description = "Kubernetes Penetration Testing tool";
+    homepage = "https://github.com/inguardians/peirates";
+    changelog = "https://github.com/inguardians/peirates/blob/${finalAttrs.src.rev}/changelog.md";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "peirates";
+  };
+})
