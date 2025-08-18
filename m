From: =?utf-8?q?Leon_Schwarz=C3=A4ugl?= <leon.schwarzaeugl@imba.oeaw.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.calfw: init at 0-unstable-2025-05-02
Date: Mon, 18 Aug 2025 22:01:21 +0000
Message-ID: <434850.patch.fd5eb3ffc352@nixpkgs.nixlore.dev>
In-Reply-To: <434850@nixpkgs.nixlore.dev>
References: <434850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434850/commits/fd5eb3ffc3526b3b45b916bb6c9af1e6f4b8a2c9
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/calfw/package.nix         | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/calfw/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calfw/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calfw/package.nix
new file mode 100644
index 000000000000..c3c5579eacdf
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calfw/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  melpaBuild,
+  howm,
+}:
+
+melpaBuild {
+  pname = "calfw";
+  version = "0-unstable-2025-05-02";
+  src = fetchFromGitHub {
+    owner = "haji-ali";
+    repo = "emacs-calfw";
+    rev = "de99e8e848ee03811388f433f7eb0400976b791d";
+    hash = "sha256-Wu7rKM72/umFqXNMmQ5lY/C/EhXPRCLzo6K/J0f1t70=";
+  };
+
+  packageRequires = [ howm ];
+
+  meta = {
+    homepage = "https://github.com/haji-ali/emacs-calfw";
+    description = "Calendar framework for Emacs";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      swarsel
+    ];
+  };
+}
