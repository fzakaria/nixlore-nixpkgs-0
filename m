From: "John Hamelink" <me@johnhame.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.magit-standup: init at 0-unstable-2026-02-16
Date: Sat, 15 Aug 2026 02:50:18 +0000
Message-ID: <552858.patch.50693c953a12@nixpkgs.nixlore.dev>
In-Reply-To: <552858@nixpkgs.nixlore.dev>
References: <552858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552858/commits/50693c953a12bcee2c3bb5e76cf5e8eca0c6054f
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use unstableGitUpdater
---
 .../manual-packages/magit-standup/package.nix | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/magit-standup/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/magit-standup/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/magit-standup/package.nix
new file mode 100644
index 000000000000..eff885260288
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/magit-standup/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  unstableGitUpdater,
+  melpaBuild,
+  fetchFromGitHub,
+  magit,
+}:
+melpaBuild {
+  pname = "magit-standup";
+  version = "0-unstable-2026-02-16";
+  src = fetchFromGitHub {
+    owner = "function-artisans";
+    repo = "magit-standup";
+    rev = "876b1a592e131eede23de45784ea769fb16e18af";
+    hash = "sha256-ALvkO3nOkg+n53FSzcSG36BGsOThg5rBQAVegdw2f88=";
+  };
+
+  packageRequires = [ magit ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/function-artisans/magit-standup";
+    description = "Collect recent git commits for standup notes";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ johnhamelink ];
+  };
+}
