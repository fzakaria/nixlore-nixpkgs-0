From: "Lukas" <37246258+1H0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-tpc: init at 1.0.12
Date: Sun, 19 Apr 2026 14:25:09 +0000
Message-ID: <511404.patch.05810d7a420f@nixpkgs.nixlore.dev>
In-Reply-To: <511404@nixpkgs.nixlore.dev>
References: <511404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511404/commits/05810d7a420ff225127a99608e1fdcdf26a194fb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4b86011d17505e6c0213bc44711705604871aac9)
---
 pkgs/by-name/go/go-tpc/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/go/go-tpc/package.nix

diff --git a/pkgs/by-name/go/go-tpc/package.nix b/pkgs/by-name/go/go-tpc/package.nix
new file mode 100644
index 000000000000..d0ab9375d9ca
--- /dev/null
+++ b/pkgs/by-name/go/go-tpc/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-tpc";
+  version = "1.0.12";
+
+  src = fetchFromGitHub {
+    owner = "pingcap";
+    repo = "go-tpc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-O+zHHSjucFh8T42P/IQAA993DmskJfoo1WdO8T95I88=";
+  };
+
+  vendorHash = "sha256-JInXHnHW5jfKism5OscYSJJjBBB7URYLSVpo4EJ/HAs=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X 'main.version=${finalAttrs.version}'"
+  ];
+
+  meta = {
+    description = "Toolbox to benchmark TPC workloads in Go";
+    homepage = "https://github.com/pingcap/go-tpc";
+    license = lib.licenses.asl20;
+    mainProgram = "go-tpc";
+    maintainers = with lib.maintainers; [ lks ];
+  };
+})
