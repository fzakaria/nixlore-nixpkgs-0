From: "neural-blade" <64137177+neural-blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lis: init at 2.1.10
Date: Mon, 29 Sep 2025 16:26:00 +0000
Message-ID: <447222.patch.80ed44292147@nixpkgs.nixlore.dev>
In-Reply-To: <447222@nixpkgs.nixlore.dev>
References: <447222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447222/commits/80ed44292147a7d9b73bbd16bfc84feb2fcbbfd2
X-GitHub-Login: carmelosca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lis/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/li/lis/package.nix

diff --git a/pkgs/by-name/li/lis/package.nix b/pkgs/by-name/li/lis/package.nix
new file mode 100644
index 000000000000..bc02a046a6b7
--- /dev/null
+++ b/pkgs/by-name/li/lis/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lis";
+  version = "2.1.10";
+
+  src = fetchzip {
+    url = "https://www.ssisc.org/lis/dl/lis-${finalAttrs.version}.zip";
+    hash = "sha256-rRtme4ItbvL8xGBSeoCD5f+INPPhmlON8cVt+q+puSc=";
+  };
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://www.ssisc.org/lis/";
+    description = "Library of Iterative Solvers for linear systems";
+    longDescription = ''
+      Lis (Library of Iterative Solvers for linear systems, pronounced [lis])
+      is a parallel software library to solve discretized linear equations and
+      eigenvalue problems that arise from the numerical solution of
+      partial differential equations using iterative methods.
+    '';
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ neural-blade ];
+    platforms = lib.platforms.unix;
+  };
+})
