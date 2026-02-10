From: "Nettika" <nettika@leaf.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] diskgraph: init at 0-unstable-2025-11-13
Date: Tue, 10 Feb 2026 04:14:49 +0000
Message-ID: <488944.patch.c3e8209d5909@nixpkgs.nixlore.dev>
In-Reply-To: <488944@nixpkgs.nixlore.dev>
References: <488944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488944/commits/c3e8209d590962efb74ec6aa18b6f1434aa4da89
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diskgraph/package.nix | 33 +++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/di/diskgraph/package.nix

diff --git a/pkgs/by-name/di/diskgraph/package.nix b/pkgs/by-name/di/diskgraph/package.nix
new file mode 100644
index 000000000000..1a2640472ebf
--- /dev/null
+++ b/pkgs/by-name/di/diskgraph/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "diskgraph";
+  version = "0-unstable-2025-11-13";
+
+  src = fetchFromGitHub {
+    owner = "stolk";
+    repo = "diskgraph";
+    rev = "9a515fc620a792d118763ea591c304792e511274";
+    hash = "sha256-iL4u63/dGapOSK7AuV1FChDUcwsBOcx0TYAhcH9E+S0=";
+  };
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = {
+    description = "Terminal-based monitor for disk I/O";
+    homepage = "https://github.com/stolk/diskgraph";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      fliegendewurst
+      nettika
+    ];
+    mainProgram = "diskgraph";
+    platforms = lib.platforms.linux;
+  };
+}
