From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/26] freebsd.nvmecontrol: init
Date: Fri, 06 Mar 2026 20:16:32 +0000
Message-ID: <497339.patch.d3b51e50571f@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/d3b51e50571fb3387678ce79b635bc0543007cc4
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 .../bsd/freebsd/pkgs/nvmecontrol.nix          | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/nvmecontrol.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/nvmecontrol.nix b/pkgs/os-specific/bsd/freebsd/pkgs/nvmecontrol.nix
new file mode 100644
index 000000000000..47e9ce3c6edf
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/nvmecontrol.nix
@@ -0,0 +1,23 @@
+{
+  mkDerivation,
+  libnvmf,
+  libnv,
+  libsbuf,
+}:
+mkDerivation {
+  path = "sbin/nvmecontrol";
+  extraPaths = [
+    "sys/dev/nvme"
+  ];
+  outputs = [
+    "out"
+    "debug"
+  ];
+  buildInputs = [
+    libnvmf
+    libnv
+    libsbuf
+  ];
+
+  MK_TESTS = "no";
+}
