From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netfoil: init at 0.2.1
Date: Sun, 16 Nov 2025 13:53:51 +0000
Message-ID: <462238.patch.c25481961b8e@nixpkgs.nixlore.dev>
In-Reply-To: <462238@nixpkgs.nixlore.dev>
References: <462238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462238/commits/c25481961b8e264a3d1e5f5942eecf59970e3977
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netfoil/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ne/netfoil/package.nix

diff --git a/pkgs/by-name/ne/netfoil/package.nix b/pkgs/by-name/ne/netfoil/package.nix
new file mode 100644
index 000000000000..d841981a0296
--- /dev/null
+++ b/pkgs/by-name/ne/netfoil/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "netfoil";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "tinfoil-factory";
+    repo = "netfoil";
+    tag = "v${version}";
+    hash = "sha256-1JpnVaU17uxQu0O8R0kfl7lCE3YMd/XFmbq9KUMAKqY=";
+  };
+
+  __structuredAttrs = true;
+
+  env.CGO_ENABLED = 0;
+
+  proxyVendor = true;
+
+  vendorHash = "sha256-xtc1zCSLuez9POx/jEjre0uVmvWvCW0TpXPFVi2p+CY=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Minimal, filtering, DNS proxy";
+    homepage = "https://github.com/tinfoil-factory/netfoil";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      sgo
+      marcusramberg
+    ];
+    mainProgram = "netfoil";
+  };
+}
