From: "Moinak Bhattacharyya" <moinakb001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brave-sync: Add package brave-sync to nixpkgs
Date: Thu, 02 Oct 2025 15:43:09 +0000
Message-ID: <448018.patch.bb616949db9d@nixpkgs.nixlore.dev>
In-Reply-To: <448018@nixpkgs.nixlore.dev>
References: <448018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448018/commits/bb616949db9d472c961ed5250bd3e35e3212f564
X-GitHub-Login: moinakb001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brave-sync/package.nix | 45 ++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/br/brave-sync/package.nix

diff --git a/pkgs/by-name/br/brave-sync/package.nix b/pkgs/by-name/br/brave-sync/package.nix
new file mode 100644
index 000000000000..271123ac4099
--- /dev/null
+++ b/pkgs/by-name/br/brave-sync/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "brave-sync";
+  version = "0.1.21-unstable-2025-10-02";
+
+  vendorHash = "sha256-zJaaLj/44oGFyIaX5V4F13zUOHRt4UawpPaglxdcYKI=";
+
+  src = fetchFromGitHub {
+    owner = "brave";
+    repo = "go-sync";
+    rev = "9aaf1352afe5250fe3565361f82e80b95f8a5792";
+    hash = "sha256-NdPdjpN6EX9OLfyW0XXwUaKzj2N4K3J/ToI5Tja1MzY=";
+  };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/brave/go-sync/server.version=${version}"
+    "-X github.com/brave/go-sync/server.buildTime=0"
+    "-X github.com/brave/go-sync/server.commit=${src.rev}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/go-sync $out/bin/brave-sync
+  '';
+
+  # Network tests hang (only in the nixbld environment) and there
+  # are a few timeouts. Disabling for now.
+  doCheck = false;
+
+  meta = {
+    description = "Sync server implemented in go to communicate with Brave sync clients";
+    mainProgram = "brave-sync";
+    homepage = "https://github.com/brave/go-sync";
+    maintainers = with lib.maintainers; [
+      moinakb001
+    ];
+    license = lib.licenses.mit;
+  };
+}
