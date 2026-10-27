From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.magit-difftastic: init at 0-unstable-2026-10-07
Date: Tue, 27 Oct 2026 03:02:01 +0000
Message-ID: <579497.patch.0ce8e7ef53bd@nixpkgs.nixlore.dev>
In-Reply-To: <579497@nixpkgs.nixlore.dev>
References: <579497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579497/commits/0ce8e7ef53bd9847b89b6895be4343be4b0783b9
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../magit-difftastic/package.nix              | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/magit-difftastic/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/magit-difftastic/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/magit-difftastic/package.nix
new file mode 100644
index 000000000000..17c19f2975e1
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/magit-difftastic/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  nix-update-script,
+  magit,
+  difftastic,
+}:
+
+melpaBuild {
+  pname = "magit-difftastic";
+  version = "0-unstable-2026-10-07";
+
+  src = fetchFromGitHub {
+    owner = "rschmukler";
+    repo = "magit-difftastic";
+    rev = "9394ab5e7a29d4507cc69471ea13a14a4bf78da1";
+    hash = "sha256-+/eF/FFgwdRX0wX2reCoNXmwIgH7ZsoJLJXGKqN6Vsk=";
+  };
+
+  packageRequires = [
+    magit
+    difftastic
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
+
+  meta = {
+    description = "Integrate difftastic into magit";
+    homepage = "https://github.com/rschmukler/magit-difftastic";
+    maintainers = [ lib.maintainers.shunueda ];
+    license = lib.licenses.mit;
+  };
+}
