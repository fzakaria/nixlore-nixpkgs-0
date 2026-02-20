From: =?utf-8?q?Daniels_=C5=A0atcs?= <dev@dshatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kraft-invoicing: init at 2.0.0
Date: Fri, 20 Feb 2026 19:44:48 +0000
Message-ID: <492567.patch.3476f913c836@nixpkgs.nixlore.dev>
In-Reply-To: <492567@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567/commits/3476f913c8364c540a0603e5927a92bf3ac7184f
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  6 ---
 pkgs/by-name/kr/kraft-invoicing/package.nix | 51 +++++++++++++++++++++
 2 files changed, 51 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/kr/kraft-invoicing/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3add82e28adb..ca36ed670ad8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7366,12 +7366,6 @@
     github = "DSeeLP";
     githubId = 46624152;
   };
-  dsferruzza = {
-    email = "david.sferruzza@gmail.com";
-    github = "dsferruzza";
-    githubId = 1931963;
-    name = "David Sferruzza";
-  };
   dshatz = {
     email = "dev@dshatz.com";
     github = "dshatz";
diff --git a/pkgs/by-name/kr/kraft-invoicing/package.nix b/pkgs/by-name/kr/kraft-invoicing/package.nix
new file mode 100644
index 000000000000..6319a84a8250
--- /dev/null
+++ b/pkgs/by-name/kr/kraft-invoicing/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  libgit2,
+  kdePackages,
+  stdenv,
+  cmake,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kraft-invoicing";
+  version = "2.0.0";
+  src = fetchFromGitHub {
+    owner = "dragotin";
+    repo = "kraft";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eDd7Bg8CC4bxrlEvHFLGKbbM42eNNKTYKQCBQf+Typ4=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs =
+    with kdePackages;
+    [
+      extra-cmake-modules
+      kio
+      kidletime
+      kxmlgui
+      kcmutils
+      libplasma
+      plasma5support
+      kcontacts
+      ktexttemplate
+      akonadi
+      akonadi-contacts
+    ]
+    ++ [ libgit2 ];
+
+  meta = {
+    license = lib.licenses.gpl2Plus;
+    homepage = "https://volle-kraft-voraus.de";
+    description = "Kraft helps to handle your daily quotes and invoices in your small business.";
+    maintainers = [ lib.maintainers.dshatz ];
+    mainProgram = "kraft";
+  };
+})
