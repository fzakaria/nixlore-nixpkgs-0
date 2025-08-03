From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] Docs: mention the *mobile* module
Date: Sun, 03 Aug 2025 13:22:07 +0000
Message-ID: <430636.patch.0b42a33c6bca@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/0b42a33c6bca48fbca7131712eacd4ddb9671989
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../calamares-nixos-extensions/src/README.md  | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/README.md b/pkgs/by-name/ca/calamares-nixos-extensions/src/README.md
index 7a45927179a6..2e9b37a3209f 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/README.md
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/README.md
@@ -1,7 +1,7 @@
 # Calamares Branding and Module Examples
 
 > A *branding component* in Calamares is a description of the
-> produce (i.e. distribution) being installed along with a "slideshow" 
+> produce (i.e. distribution) being installed along with a "slideshow"
 > that is displayed during the installation phase of Calamares.
 >
 > A *module* adds functionality to Calamares; modules may be written
@@ -18,8 +18,8 @@ modules for Calamares.
   - [KaOS](branding/kaos_branding/branding.desc) branding example
   - [SameGame](branding/samegame/branding.desc) branding example
 - [Module](#module) documentation
-  
-## Branding 
+
+## Branding
 
 > Branding shapes the **look** of Calamares to your distro
 
@@ -62,7 +62,7 @@ and documentation for the framework that Calamares ships with.
   parts of Calamares.
 
   See the [styling paragraph](https://github.com/calamares/calamares/wiki/Deploy-Guide#styling-calamares) of the deployment guide for more details.
-   
+
 ### Testing a Branding Component
 
 If Calamares is installed, then the Calamares QML support files
@@ -72,7 +72,7 @@ branding component is free to do whatever is interesting in QML.
 
 The tool for quickly viewing QML files is `qmlscene`, which is
 included with the Qt development tools. It can be used to
-preview a Calamares branding component (slideshow) without starting 
+preview a Calamares branding component (slideshow) without starting
 Calamares.  If the component uses translations, you will need to
 build the translations first (using Qt Linguist `lrelease`, or by
 using the normal build system for branding components).
@@ -87,7 +87,7 @@ qmlscene \
     -translation build/calamares-fancy_nl.qm \
     -I /usr/local/share/calamares/qml \
     -geometry 600x400 \
-    fancy/show.qml 
+    fancy/show.qml
 ```
 
 This starts the viewer with the Dutch (nl) translation, using the
@@ -104,7 +104,7 @@ every time.
 ### Calamares Branding API
 
 The slideshow which is configured in the branding files can have
-one of two "API styles". 
+one of two "API styles".
 
 - Version 1 is loaded when the slideshow starts. If the slideshow is
   large, or contains remote content, then this may be slow.
@@ -116,11 +116,11 @@ If the slideshow QML defines functions
 `onActivate()` and `onLeave()` then those functions
 are called when the slideshow becomes visible and when the installation is finished.
 These can be used to start and stop timers or sound effects or
-whatever. 
+whatever.
 
 In addition, if the slideshow QML defines a property
 `activatedInCalamares` then it is set to `true`
-when the slideshow becomes visible, and to `false` when 
+when the slideshow becomes visible, and to `false` when
 the installation is finished. This can also be used to
 start timers, etc.
 
@@ -135,6 +135,8 @@ listed in the *show* phase, and may run jobs if listed in the
 *exec*  phase) and a Python job module (no UI, runs in the *exec*
 phase).
 
+### Example Modules
+
 - [filekeeper](modules/filekeeper/CMakeLists.txt) is a C++ **job** module
   to copy files from the host (live) system to the target system at
   the end of installation, like logfiles. (This module is made obsolete
@@ -146,6 +148,14 @@ phase).
   module that just serves to slow down an installation by delaying
   a configurable (default 30 seconds) amount of time.
 
+### Functional Modules
+
+- [mobile](modules/mobile/CMakeLists.txt) is a QML **view** that
+  takes over a number of other view steps. It is specific to
+  mobile phone use, possibly specific to PostmarketOS. It does
+  a number of "welcome to your new phone" things, e.g.
+  with PostmarketOS installed on a PinePhone.
+
 ### CMake Preparation
 
 The single macro `calamares_add_module_subdirectory()`
