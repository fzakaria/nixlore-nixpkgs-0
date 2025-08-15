From: "mannerbund" <apostalimus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.eglot-booster: init at 0-unstable-2025-07-16
Date: Fri, 15 Aug 2025 15:24:53 +0000
Message-ID: <434002.patch.1b3bdd450f65@nixpkgs.nixlore.dev>
In-Reply-To: <434002@nixpkgs.nixlore.dev>
References: <434002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434002/commits/1b3bdd450f655da604ffe7404f80c9fe72bd7408
X-GitHub-Login: gutworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/eglot-booster/package.nix | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-booster/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-booster/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-booster/package.nix
new file mode 100644
index 000000000000..e11936f7e5a3
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-booster/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "eglot-booster";
+  version = "0-unstable-2025-07-16";
+
+  src = fetchFromGitHub {
+    owner = "jdtsmith";
+    repo = "eglot-booster";
+    rev = "cab7803c4f0adc7fff9da6680f90110674bb7a22";
+    hash = "sha256-xUBQrQpw+JZxcqT1fy/8C2tjKwa7sLFHXamBm45Fa4Y=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/jdtsmith/eglot-booster";
+    description = "Boost eglot using lsp-booster";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ mannerbund ];
+  };
+}
