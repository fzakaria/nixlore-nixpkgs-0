From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] protorpc: init at 1.1.2
Date: Mon, 04 Aug 2025 14:33:30 +0000
Message-ID: <430949.patch.dd23f0d9dca7@nixpkgs.nixlore.dev>
In-Reply-To: <430949@nixpkgs.nixlore.dev>
References: <430949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430949/commits/dd23f0d9dca712722e9ff8db870761c24513c907
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protorpc/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/pr/protorpc/package.nix

diff --git a/pkgs/by-name/pr/protorpc/package.nix b/pkgs/by-name/pr/protorpc/package.nix
new file mode 100644
index 000000000000..72764652d51f
--- /dev/null
+++ b/pkgs/by-name/pr/protorpc/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "protorpc";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "chai2010";
+    repo = "protorpc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yu4aSWM0TNnGGLAA6NApMekHMi6e+McGRndi8ptdXfY=";
+  };
+
+  vendorHash = "sha256-qGFPUNomcFHRBX33WWdYaAY7196RljwFKuS+EZhKKz8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Google Protocol Protobufs RPC for Go";
+    homepage = "https://github.com/chai2010/protorpc";
+    changelog = "https://github.com/chai2010/protorpc/blob/${finalAttrs.src.rev}/changelog.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+})
