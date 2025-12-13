From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.printers: patch hardcoded binary paths
Date: Sat, 13 Dec 2025 16:17:18 +0000
Message-ID: <470476.patch.2508214c3c4e@nixpkgs.nixlore.dev>
In-Reply-To: <470476@nixpkgs.nixlore.dev>
References: <470476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470476/commits/2508214c3c4e601a52145503121bd50e1e4eddcf
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/extensionOverrides.nix   |  9 ++++
 .../printers_at_linux-man.org.patch           | 42 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/desktops/gnome/extensions/extensionOverridesPatches/printers_at_linux-man.org.patch

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index c9938f2c9015..89c9e772041d 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitLab,
   cpio,
+  cups,
   ddcutil,
   easyeffects,
   gjs,
@@ -169,6 +170,14 @@ lib.trivial.pipe super [
     }
   ))
 
+  (patchExtension "printers@linux-man.org" (old: {
+    patches = [
+      (replaceVars ./extensionOverridesPatches/printers_at_linux-man.org.patch {
+        inherit cups;
+      })
+    ];
+  }))
+
   (patchExtension "system-monitor@gnome-shell-extensions.gcampax.github.com" (old: {
     patches = [
       (replaceVars
diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/printers_at_linux-man.org.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/printers_at_linux-man.org.patch
new file mode 100644
index 000000000000..ed13f99e7ef3
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/printers_at_linux-man.org.patch
@@ -0,0 +1,42 @@
+diff --git a/extension.js b/extension.js
+index 91b81dc..e4a2552 100755
+--- a/extension.js
++++ b/extension.js
+@@ -122,8 +122,8 @@ const PrintersManager = GObject.registerClass(class PrintersManager extends Pane
+         this.menu.addMenuItem(printers);
+ //Add Printers
+         this.printers = [];
+-        let p_list = await exec_async(['/usr/bin/lpstat', '-a']);
+-        let p_default = await exec_async(['/usr/bin/lpstat', '-d']);
++        let p_list = await exec_async(['@cups@/bin/lpstat', '-a']);
++        let p_default = await exec_async(['@cups@/bin/lpstat', '-d']);
+         if(p_default.split(': ')[1] != undefined) p_default = p_default.split(': ')[1].trim();
+         else p_default = 'no default';
+         p_list = p_list.split('\n');
+@@ -143,7 +143,7 @@ const PrintersManager = GObject.registerClass(class PrintersManager extends Pane
+             }
+         }
+ //Jobs
+-        let p_jobs = await exec_async(['/usr/bin/lpstat', '-o']);
++        let p_jobs = await exec_async(['@cups@/bin/lpstat', '-o']);
+ //Cancel all Jobs
+         if(p_jobs.length > 0) {
+             this.menu.addMenuItem(new PopupMenu.PopupSeparatorMenuItem());
+@@ -154,7 +154,7 @@ const PrintersManager = GObject.registerClass(class PrintersManager extends Pane
+ //Add Jobs
+         p_jobs = p_jobs.split(/\n/);
+         this.jobsCount = p_jobs.length - 1
+-        let p_jobs2 = await exec_async(['/usr/bin/lpq', '-a']);
++        let p_jobs2 = await exec_async(['@cups@/bin/lpq', '-a']);
+         p_jobs2 = p_jobs2.replace(/\n/g, ' ').split(/\s+/);
+         let sendJobs = [];
+         for(var n = 0; n < p_jobs.length - 1; n++) {
+@@ -194,7 +194,7 @@ const PrintersManager = GObject.registerClass(class PrintersManager extends Pane
+         this.show();
+         if(this.show_icon == 0 || (this.show_icon == 1 && this.printersCount > 0) || (this.show_icon == 2 && this.jobsCount > 0)) {
+ 			this.show();
+-			let p_error = await exec_async(['/usr/bin/lpstat', '-l']);
++			let p_error = await exec_async(['@cups@/bin/lpstat', '-l']);
+ 			this.printError = p_error.indexOf('Unable') >= 0 || p_error.indexOf(' not ') >= 0 || p_error.indexOf(' failed') >= 0;
+ 			if(this.printWarning) this._icon.icon_name = warningIcon;
+ 			else if(this.show_error && this.printError) this._icon.icon_name = errorIcon;
