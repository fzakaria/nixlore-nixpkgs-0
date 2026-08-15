From: "John Hamelink" <me@johnhame.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.dir-config: init at 1.0.2
Date: Sat, 15 Aug 2026 02:23:05 +0000
Message-ID: <552845.patch.30559053771d@nixpkgs.nixlore.dev>
In-Reply-To: <552845@nixpkgs.nixlore.dev>
References: <552845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552845/commits/30559053771dcc0fd313de974d9ae706fbd57554
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++++
 .../manual-packages/dir-config/package.nix    | 25 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/dir-config/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ed1f2c3b5540..c0d06508a70e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13611,6 +13611,12 @@
     githubId = 32305209;
     name = "John Children";
   };
+  johnhamelink = {
+    email = "me@johnhame.link";
+    github = "johnhamelink";
+    githubId = 101739;
+    name = "John Hamelink";
+  };
   johnjohnstone = {
     email = "jjohnstone@riseup.net";
     github = "johnjohnstone";
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/dir-config/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/dir-config/package.nix
new file mode 100644
index 000000000000..ae2a3da35ba5
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/dir-config/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+melpaBuild {
+  pname = "dir-config";
+  version = "1.0.2";
+  src = fetchFromGitHub {
+    owner = "jamescherti";
+    repo = "dir-config.el";
+    rev = "5620beabc842f5d63c02c90d28618d5c67fdf94e";
+    hash = "sha256-s+aKzPe0LSg875G6l6uSsmgdCqYYwqSt7DH4GXNSEms=";
+  };
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/jamescherti/dir-config.el";
+    description = "Automatically find and load the .dir-config.el Elisp file";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ johnhamelink ];
+  };
+}
