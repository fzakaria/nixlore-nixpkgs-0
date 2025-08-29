From: "Adam Clark" <clark.adam.p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sqm-scripts: add 1.6.0
Date: Fri, 29 Aug 2025 04:50:29 +0000
Message-ID: <438127.patch.012c5ad0e6ed@nixpkgs.nixlore.dev>
In-Reply-To: <438127@nixpkgs.nixlore.dev>
References: <438127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438127/commits/012c5ad0e6ed5cb6ace1dc6cc9a378beca1549a2
X-GitHub-Login: clarkadamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqm-scripts/package.nix | 29 +++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/sq/sqm-scripts/package.nix

diff --git a/pkgs/by-name/sq/sqm-scripts/package.nix b/pkgs/by-name/sq/sqm-scripts/package.nix
new file mode 100644
index 000000000000..17b24b1f47fc
--- /dev/null
+++ b/pkgs/by-name/sq/sqm-scripts/package.nix
@@ -0,0 +1,29 @@
+{
+  pkgs,
+  lib,
+  stdenv,
+  ...
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sqm-scripts";
+  version = "1.6.0";
+  src = pkgs.fetchFromGitHub {
+    owner = "tohojo";
+    repo = "sqm-scripts";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GjboEi4AOYAkzMCSTEmLKNuowSbUgeRDukL87Q6xCw4=";
+  };
+  installFlags = [
+    "DESTDIR=$(out)"
+    "PREFIX="
+  ];
+  meta = {
+    description = "Set of scripts using the Linux qdisc mechanism to configure traffic shaping and scheduling";
+    homepage = "https://github.com/tohojo/sqm-scripts";
+    changelog = "https://github.com/tohojo/sqm-scripts/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.clarkadamp ];
+    mainProgram = "sqm";
+    platforms = lib.platforms.linux;
+  };
+})
