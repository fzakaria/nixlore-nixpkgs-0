From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mg-troglobit: init at 4.6
Date: Mon, 02 Nov 2026 09:04:37 +0000
Message-ID: <582150.patch.31cc931e8b6f@nixpkgs.nixlore.dev>
In-Reply-To: <582150@nixpkgs.nixlore.dev>
References: <582150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582150/commits/31cc931e8b6fb9adcf6252f3b53e3931574f5ac7
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds mg-troglobit, a portable version of mg(1) that is not
unmaintained like the upstream mg(1) package we currently have in the
tree.

Besides, it also supports various new cool improvements, such as syntax
highlighting and UTF-8 support.

See also #546583 for a larger rationale there.
---
 pkgs/by-name/mg/mg-troglobit/package.nix | 36 ++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/mg/mg-troglobit/package.nix

diff --git a/pkgs/by-name/mg/mg-troglobit/package.nix b/pkgs/by-name/mg/mg-troglobit/package.nix
new file mode 100644
index 000000000000..3caf2b733cd7
--- /dev/null
+++ b/pkgs/by-name/mg/mg-troglobit/package.nix
@@ -0,0 +1,36 @@
+{
+  autoreconfHook,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mg-troglobit";
+  version = "4.6";
+
+  src = fetchFromGitHub {
+    owner = "troglobit";
+    repo = "mg";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uRuCDzIDO/+GhEufPP1TGhhbZ29PJ/KrZGGuIfc7B0Q=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+  enableParallelBuilding = true;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Micro (GNU) Emacs-like text editor";
+    homepage = "https://github.com/troglobit/mg";
+    maintainers = with lib.maintainers; [ cve ];
+    license = lib.licenses.publicDomain;
+    mainProgram = "mg";
+    platforms = lib.platforms.all;
+  };
+})
