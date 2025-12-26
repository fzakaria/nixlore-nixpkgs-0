From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcrook: init at 2.3.2
Date: Fri, 26 Dec 2025 20:23:49 +0000
Message-ID: <474424.patch.ae907f70cf3d@nixpkgs.nixlore.dev>
In-Reply-To: <474424@nixpkgs.nixlore.dev>
References: <474424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474424/commits/ae907f70cf3da4354639583b89ba64c3c13f6265
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to do OSINT

https://github.com/ax-i-om/bitcrook
---
 pkgs/by-name/bi/bitcrook/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/bi/bitcrook/package.nix

diff --git a/pkgs/by-name/bi/bitcrook/package.nix b/pkgs/by-name/bi/bitcrook/package.nix
new file mode 100644
index 000000000000..3dcf27e3ba5f
--- /dev/null
+++ b/pkgs/by-name/bi/bitcrook/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "bitcrook";
+  version = "2.3.2";
+
+  src = fetchFromGitHub {
+    owner = "ax-i-om";
+    repo = "bitcrook";
+    tag = "v${version}";
+    hash = "sha256-O2u5e6LmfrxsfrBY3OPFTottheGO+ue8qMLqbDVMBhA=";
+  };
+
+  vendorHash = "sha256-19uN+jTqZDqIu/rqS/U9JSnZWowTlLAgHG7+YhXaOd4=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  # Tests require network access
+  doCheck = false;
+
+  meta = {
+    description = "Tool to do OSINT";
+    homepage = "https://github.com/ax-i-om/bitcrook";
+    changelog = "https://github.com/ax-i-om/bitcrook/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "bitcrook";
+  };
+}
