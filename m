From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.modus-themes-exporter: init at 0-unstable-2026-04-24
Date: Tue, 07 Jul 2026 00:12:14 +0000
Message-ID: <539106.patch.0634617eb777@nixpkgs.nixlore.dev>
In-Reply-To: <539106@nixpkgs.nixlore.dev>
References: <539106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539106/commits/0634617eb7776f624662c28b50138f17498c6e73
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modus-themes-exporter/package.nix         | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/modus-themes-exporter/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/modus-themes-exporter/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/modus-themes-exporter/package.nix
new file mode 100644
index 000000000000..67b3c50b35d5
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/modus-themes-exporter/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  modus-themes,
+  nix-update-script,
+}:
+melpaBuild {
+  pname = "modus-themes-exporter";
+  version = "0-unstable-2026-04-24";
+
+  src = fetchFromGitHub {
+    owner = "protesilaos";
+    repo = "modus-themes-exporter";
+    rev = "a19c4b0f22d353afcd441fbbc6c0565858a86c9b";
+    hash = "sha256-/PCCArQUV1uhhbOC3fqSuUkgDqc4+QlLubTtjx8/vGc=";
+  };
+
+  packageRequires = [ modus-themes ];
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
+
+  meta = {
+    description = "Export a Modus themes to another application";
+    homepage = "https://github.com/protesilaos/modus-themes-exporter";
+    maintainers = [ lib.maintainers.HeitorAugustoLN ];
+    license = lib.licenses.gpl3Plus;
+  };
+}
