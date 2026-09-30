From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flat-remix-gtk: reinit at 20240730
Date: Wed, 30 Sep 2026 02:03:09 +0000
Message-ID: <568460.patch.9a25932a5cab@nixpkgs.nixlore.dev>
In-Reply-To: <568460@nixpkgs.nixlore.dev>
References: <568460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568460/commits/9a25932a5cabb989b52c920729f852b0d4fca668
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/fl/flat-remix-gtk/package.nix    | 41 +++++++++++++++++++
 .../fl/flat-remix-gtk/remove-gtk2.patch       | 15 +++++++
 pkgs/top-level/aliases.nix                    |  1 -
 3 files changed, 56 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/fl/flat-remix-gtk/package.nix
 create mode 100644 pkgs/by-name/fl/flat-remix-gtk/remove-gtk2.patch

diff --git a/pkgs/by-name/fl/flat-remix-gtk/package.nix b/pkgs/by-name/fl/flat-remix-gtk/package.nix
new file mode 100644
index 000000000000..025de990f9b6
--- /dev/null
+++ b/pkgs/by-name/fl/flat-remix-gtk/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "flat-remix-gtk";
+  version = "20240730";
+
+  src = fetchFromGitHub {
+    owner = "daniruiz";
+    repo = "flat-remix-gtk";
+    tag = finalAttrs.version;
+    hash = "sha256-EWe84bLG14RkCNbHp0S5FbUQ5/Ye/KbCk3gPTsGg9oQ=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # The GTK2 themes need gtk-engine-murrine, which is no longer packaged.
+  # Replace with EXCLUDE=gtk-2.0 once merged:
+  # https://github.com/daniruiz/flat-remix-gtk/pull/174
+  patches = [ ./remove-gtk2.patch ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GTK application theme inspired by material design";
+    homepage = "https://drasite.com/flat-remix-gtk";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ FlorianFranzen ];
+  };
+})
diff --git a/pkgs/by-name/fl/flat-remix-gtk/remove-gtk2.patch b/pkgs/by-name/fl/flat-remix-gtk/remove-gtk2.patch
new file mode 100644
index 000000000000..7b48cd7f73da
--- /dev/null
+++ b/pkgs/by-name/fl/flat-remix-gtk/remove-gtk2.patch
@@ -0,0 +1,15 @@
+--- a/Makefile
++++ b/Makefile
+@@ -13,7 +13,11 @@
+ 
+ install:
+ 	mkdir -p $(DESTDIR)$(PREFIX)/share/themes
+-	cp -a $(foreach theme,$(THEMES),themes/$(theme)) $(DESTDIR)$(PREFIX)/share/themes
++	for theme in $(THEMES); do \
++		mkdir -p $(DESTDIR)$(PREFIX)/share/themes/$$theme; \
++		find themes/$$theme -mindepth 1 -maxdepth 1 ! -name gtk-2.0 \
++			-exec cp -a {} $(DESTDIR)$(PREFIX)/share/themes/$$theme/ \; ; \
++	done
+ 
+ uninstall:
+ 	-rm -rf $(foreach theme,$(THEMES),$(DESTDIR)$(PREFIX)/share/themes/$(theme))
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d37d58656ef..657ec0cc1aa2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -865,7 +865,6 @@ mapAliases {
   fit-trackee = throw "'fit-trackee' has been renamed to/replaced by 'fittrackee'"; # Converted to throw 2025-10-27
   fixup_yarn_lock = throw "`fixup_yarn_lock` has been removed, please use `fixup-yarn-lock` instead."; # Added 2026-04-25
   flashrom-stable = throw "'flashrom-stable' has been renamed to/replaced by 'flashprog'"; # Converted to throw 2025-10-27
-  flat-remix-gtk = throw "'flat-remix-gtk' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   flatbuffers_2_0 = throw "'flatbuffers_2_0' has been renamed to/replaced by 'flatbuffers'"; # Converted to throw 2025-10-27
   flattenReferencesGraph = warnAlias "'flattenReferencesGraph' has been renamed to 'flatten-references-graph'" flatten-references-graph; # Added 2026-02-08
   flclash = throw "'flclash' has been removed due to low number of users and lack of maintenance."; # Added 2026-08-17
