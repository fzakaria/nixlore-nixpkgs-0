From: "Paul Alcock" <25768075+Guilvareux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notesmd-cli: init at v0.3.5
Date: Wed, 22 Apr 2026 00:42:17 +0000
Message-ID: <512230.patch.cacd07dc3288@nixpkgs.nixlore.dev>
In-Reply-To: <512230@nixpkgs.nixlore.dev>
References: <512230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512230/commits/cacd07dc32883e097be69bc3290973a19fe522e7
X-GitHub-Login: Guilvareux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../inkstitch/0001-force-frozen-True.patch    | 27 --------------
 pkgs/by-name/no/notesmd-cli/package.nix       | 35 +++++++++++++++++++
 2 files changed, 35 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/applications/graphics/inkscape/extensions/inkstitch/0001-force-frozen-True.patch
 create mode 100644 pkgs/by-name/no/notesmd-cli/package.nix

diff --git a/pkgs/applications/graphics/inkscape/extensions/inkstitch/0001-force-frozen-True.patch b/pkgs/applications/graphics/inkscape/extensions/inkstitch/0001-force-frozen-True.patch
deleted file mode 100644
index 1765a70a6e64..000000000000
--- a/pkgs/applications/graphics/inkscape/extensions/inkstitch/0001-force-frozen-True.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From cc6a14c4959931464647fca1d7c715285a990be5 Mon Sep 17 00:00:00 2001
-From: tropf <tropf@noreply.codeberg.org>
-Date: Fri, 31 Jul 2026 13:15:38 +0200
-Subject: [PATCH 1/2] force frozen=True
-
-Enforce installation in frozen mode, i.e. as a packaged version where
-source can not be modified.
----
- inkstitch.py | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/inkstitch.py b/inkstitch.py
-index efe6f6dec..be8ddf665 100644
---- a/inkstitch.py
-+++ b/inkstitch.py
-@@ -40,7 +40,7 @@ else:
-     ini = {}
- # --------------------------------------------------------------------------------------------
- 
--running_as_frozen = getattr(sys, 'frozen', None) is not None  # check if running from pyinstaller bundle
-+running_as_frozen = True
- 
- if not running_as_frozen:  # override running_as_frozen from DEBUG.toml - for testing
-     if safe_get(ini, "DEBUG", "force_frozen", default=False):
--- 
-2.54.0
-
diff --git a/pkgs/by-name/no/notesmd-cli/package.nix b/pkgs/by-name/no/notesmd-cli/package.nix
new file mode 100644
index 000000000000..a7bc2c31cf69
--- /dev/null
+++ b/pkgs/by-name/no/notesmd-cli/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+  notesmd-cli,
+}:
+
+buildGoModule rec {
+  pname = "notesmd-cli";
+  version = "v0.3.5";
+
+  src = fetchFromGitHub {
+    owner = "Yakitrak";
+    repo = "notesmd-cli";
+    rev = "${version}";
+    hash = "sha256-uogfh0XK/kR5UrPDyMZicOkj/VuYrz4LzOkGRIfEWCI=";
+  };
+
+  vendorHash = null;
+  subPackages = [ "." ];
+
+  __structuredAttrs = true;
+
+  passthru.tests.version = testers.testVersion { package = notesmd-cli; };
+
+  meta = {
+    description = "Interact with an Obsidian vault from the terminal";
+    homepage = "https://github.com/Yakitrak/notesmd-cli";
+    license = lib.licenses.mit;
+    mainProgram = "notesmd-cli";
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.guilvareux ];
+  };
+}
