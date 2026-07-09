From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.majutsu: init at 0.6.0-unstable-2026-07-09
Date: Thu, 09 Jul 2026 14:25:37 +0000
Message-ID: <540007.patch.23cfb4e2f481@nixpkgs.nixlore.dev>
In-Reply-To: <540007@nixpkgs.nixlore.dev>
References: <540007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540007/commits/23cfb4e2f481f310eb92a489c0a4505c0f65934e
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/majutsu/package.nix       | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix
new file mode 100644
index 000000000000..46aa2e404c91
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  nix-update-script,
+  magit,
+  transient,
+  with-editor,
+}:
+melpaBuild {
+  pname = "majutsu";
+  version = "0.6.0-unstable-2026-07-09";
+
+  src = fetchFromGitHub {
+    owner = "0WD0";
+    repo = "majutsu";
+    rev = "59aff9b93eac575fbccc1f4ab2d48d048e0ead9b";
+    hash = "sha256-GJ62hsHgLEFIY0ghij0VPFt1jMUGRKhI2eCroBjkxtc=";
+  };
+
+  packageRequires = [
+    magit
+    transient
+    with-editor
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
+
+  meta = {
+    description = "Magit for jujutsu";
+    homepage = "https://github.com/0WD0/majutsu";
+    maintainers = [ lib.maintainers.shunueda ];
+    license = lib.licenses.gpl3Plus;
+  };
+}
