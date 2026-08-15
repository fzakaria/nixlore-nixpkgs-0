From: "John Hamelink" <me@johnhame.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.calc-currency: init at 0-unstable-2024-12-07
Date: Sat, 15 Aug 2026 01:44:28 +0000
Message-ID: <552840.patch.7afb238d5457@nixpkgs.nixlore.dev>
In-Reply-To: <552840@nixpkgs.nixlore.dev>
References: <552840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552840/commits/7afb238d5457af58f7b0a0f676486e261cc12fdc
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/applications/editors/emacs/elisp-packages/manual-packages/calc-currency/package.nix

Co-authored-by: LIN, Jian <me@linj.tech>

Update pkgs/applications/editors/emacs/elisp-packages/manual-packages/calc-currency/package.nix

Co-authored-by: LIN, Jian <me@linj.tech>

Switch from GPL3+ to GPL3-Only license

Use date of latest change (which comes from the patch)
---
 .../manual-packages/calc-currency/package.nix | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/calc-currency/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calc-currency/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calc-currency/package.nix
new file mode 100644
index 000000000000..aeba587ea692
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calc-currency/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  fetchpatch,
+  unstableGitUpdater,
+  f,
+}:
+melpaBuild {
+  pname = "calc-currency";
+  version = "0-unstable-2024-12-07";
+  src = fetchFromGitHub {
+    owner = "jws85";
+    repo = "calc-currency";
+    rev = "7021d892ef38b01b875082aba4bae2517ce47ae6";
+    hash = "sha256-6P7oLlYYe/TS8whaS1FKqV6QMEQIDB3dN1GSpxUElXg=";
+  };
+
+  packageRequires = [
+    f
+  ];
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/jws85/calc-currency/pull/5.patch";
+      hash = "sha256-gyn696O3DoGDjmg65Ogq+6HKnfesAVqKasRV8SfFFD4=";
+    })
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/jws85/calc-currency";
+    description = "Add currency units to Emacs Calc";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ johnhamelink ];
+  };
+}
