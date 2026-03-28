From: "Lukas" <37246258+1H0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-tpc: init at 1.0.12
Date: Sat, 28 Mar 2026 10:50:40 +0000
Message-ID: <504341.patch.4b86011d1750@nixpkgs.nixlore.dev>
In-Reply-To: <504341@nixpkgs.nixlore.dev>
References: <504341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504341/commits/4b86011d17505e6c0213bc44711705604871aac9
X-GitHub-Login: 1H0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
