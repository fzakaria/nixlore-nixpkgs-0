From: "vmfunc" <celeste@router.sex>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sif: init at 0-unstable-2026-01-11
Date: Sun, 08 Feb 2026 12:34:15 +0000
Message-ID: <488317.patch.79bf1667087c@nixpkgs.nixlore.dev>
In-Reply-To: <488317@nixpkgs.nixlore.dev>
References: <488317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488317/commits/79bf1667087ce51235c7e5dff7d9a36e31ab1dd5
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sif/package.nix | 42 +++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/si/sif/package.nix

diff --git a/pkgs/by-name/si/sif/package.nix b/pkgs/by-name/si/sif/package.nix
new file mode 100644
index 000000000000..6d231958f6d2
--- /dev/null
+++ b/pkgs/by-name/si/sif/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule {
+  pname = "sif";
+  version = "0-unstable-2026-01-11";
+
+  src = fetchFromGitHub {
+    owner = "vmfunc";
+    repo = "sif";
+    tag = "automated-release-c988e54";
+    hash = "sha256-/9LRmSrji/8SCD9aHx82HwBfBRPVKzOnogw+uvDI+WI=";
+  };
+
+  vendorHash = "sha256-ztKXnOjZS/jMxsRjtF0rIZ3lKv4YjMdZd6oQFRuAtR4=";
+
+  subPackages = [ "cmd/sif" ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  # network-dependent tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modular pentesting toolkit written in Go";
+    homepage = "https://github.com/vmfunc/sif";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ vmfunc ];
+    mainProgram = "sif";
+  };
+}
