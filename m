From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] [image-slideshow] Add an example QML slideshow for images
Date: Sun, 03 Aug 2025 13:22:09 +0000
Message-ID: <430636.patch.9ef5e0ac0e76@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/9ef5e0ac0e76269f953516df065af7402772d722
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default slideshow is rather complicated for a "simple" slideshow
with images, so add an extensively-documented images-only slideshow
in QML. This can easily be extended with more images, or with
text and fanciness if the designer wants to flex more QML.
---
 .../branding/image-slideshow/ImageSlide.qml   |  64 +++++++++++
 .../branding/image-slideshow/branding.desc    |  40 +++++++
 .../src/branding/image-slideshow/show.qml     | 103 ++++++++++++++++++
 .../src/branding/image-slideshow/slide1.png   | Bin 0 -> 7170 bytes
 .../src/branding/image-slideshow/slide2.png   | Bin 0 -> 31434 bytes
 .../src/branding/image-slideshow/slide3.png   | Bin 0 -> 32172 bytes
 6 files changed, 207 insertions(+)
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/ImageSlide.qml
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/branding.desc
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/show.qml
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/slide1.png
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/slide2.png
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/slide3.png

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/ImageSlide.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/ImageSlide.qml
new file mode 100644
index 000000000000..bb5046191096
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/ImageSlide.qml
@@ -0,0 +1,64 @@
+/* === This file is part of Calamares Extensions - <http://github.com/calamares-extensions> ===
+ *
+ * SPDX-FileCopyrightText: 2021 Adriaan de Groot <groot@kde.org>
+ * SPDX-License-Identifier: BSD-2-Clause
+ */
+
+/* An *ImageSlide* is a *Slide* (it offers the API that *Presentation*
+ * expects) while displaying only a single image. This is useful
+ * for presentations that are all images, with no interaction or text.
+ */
+
+import QtQuick 2.5
+
+/* To use an *ImageSlide*, instantiate it inside your *Presentation*
+ * and set the *src* property to a path to an image file in a supported
+ * format. Relative paths are ok.
+ */
+Item {
+    id: imageslide
+
+    /* Slides should be non-visible at the start; the *Presentation*
+     * handles visibility (so that one slide at a time is visible).
+     */
+    visible: false
+    /* Make this item fill up the parent, so that alignment of the
+     * image (below) works out to "middle of the parent".
+     */
+    anchors.fill: parent
+
+    /* The *Presentation* manages visibility of children that have
+     * attribute *isSlide* and *isSlide* is set to *true*. Other
+     * children are ignored, so we need to set this so that the
+     * *ImageSlide* elements are treated like slides.
+     */
+    property bool isSlide: true;
+    /* The *Presentation* allows slides to have notes, so just leave
+     * an empty string here.
+     */
+    property string notes;
+
+
+    /* This is the important property for *ImageSlide*: the path to the
+     * image to display. When instantiating *ImageSlide*, set this for
+     * each instance. Relative paths are ok.
+     */
+    property string src;
+
+    /* The image itself. It has fixed sizes (300x150px). You could set
+     * an aspect ratio here (e.g. `height: width / 2`) as well.
+     *
+     * This binds the image source (filename) to the string *src*
+     * in the *ImageSlide* element, for convenience in setting things
+     * up in the overall slideshow. If you want to make width and
+     * height configurable, add a property above and then bind to
+     * them from the Image element.
+     */
+    Image {
+        id: image
+        source: src
+        width: 300
+        height: 150
+        anchors.centerIn: parent
+    }
+}
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/branding.desc b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/branding.desc
new file mode 100644
index 000000000000..7f4f62ddf48f
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/branding.desc
@@ -0,0 +1,40 @@
+# SPDX-FileCopyrightText: 2021 Adriaan de Groot <groot@kde.org>
+# SPDX-License-Identifier: BSD-2-Clause
+---
+componentName:  default
+# image-slideshow
+
+# Branding must define some strings for the welcome page,
+# even though this example is about the slideshow, not the rest.
+strings:
+    productName:         Mirror Linux
+    shortProductName:    Mirror
+    version:
+    shortVersion:
+    versionedName:       Mirror Linux 1.0
+    shortVersionedName:  Mirror 1.0
+    bootloaderEntryName: Mirror
+
+# These images do not exist in this branding example.
+images:
+    productLogo:         "logo.png"
+    productIcon:         "logo.png"
+    productWelcome:      "languages.png"
+
+# Dark-mode for Calamares. The slideshow can access these color values
+# through the Branding object which is always available to QML inside Calamares.
+style:
+   sidebarBackground:    "#36393e"
+   sidebarText:          "#efefef"
+   sidebarTextSelect:    "#2eb69b"
+   sidebarTextHighlight: "#313338"
+
+# The actual slideshow. API version 2 means that the QML is loaded at
+# startup. This is **slightly** slower at startup, but means that by
+# the time we reach the slideshow, it is loaded and ready-to-go.
+#
+# A v2 slideshow **may** have an onActivate() and onLeave() function,
+# although Calamares will complain if it does not.
+slideshow:               "show.qml"
+slideshowAPI:            2
+
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/show.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/show.qml
new file mode 100644
index 000000000000..2c26d9cdf507
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/show.qml
@@ -0,0 +1,103 @@
+/* === This file is part of Calamares Extensions - <http://github.com/calamares-extensions> ===
+ *
+ * SPDX-FileCopyrightText: 2021 Adriaan de Groot <groot@kde.org>
+ * SPDX-License-Identifier: BSD-2-Clause
+ */
+
+/* This is a simple slideshow for use during the *exec* phase of
+ * installation, that displays a handful of slides. It uses
+ * the *Presentation* QML components -- this allows, for instance,
+ * notes to be added to slides, and for arrow navigation to be
+ * used. But at its core it's just a bunch of images, repeating.
+ *
+ * For this kind of limited functionality, it may be better to
+ * use the "plain images" slideshow format in Calamares, although
+ * then you don't have any say in how things are animated.
+ *
+ * This slideshow is written for *slideshowAPI* version 1, so in
+ * `branding.desc` set that appropriately.
+ */
+
+
+import QtQuick 2.0  // Basic QML
+import calamares.slideshow 1.0  // Calamares slideshow: Presentation
+import io.calamares.ui 1.0  // Calamares internals: Branding
+
+/* *Presentation* comes from the pre-installed calamares.slideshow
+ * that comes with Calamares itself. See `Presentation.qml` in the
+ * Calamares repository for details and documentation.
+ *
+ * The important parts of presentation are:
+ *  - it has a property *activatedInCalamares* which is set to *true*
+ *    when the slideshow becomes visible, *false* afterwards.
+ *  - it expects one or more children with a property *isSlide*
+ *    set to *true*.
+ *  - it has a function *goToNextSlide()* to do just that (where
+ *    "slides" is the sequence of children that have property
+ *    *isSlide* set to *true*.
+ *
+ */
+Presentation
+{
+    id: presentation
+
+    /* This timer ticks once per second (1000ms, set in *interval*)
+     * and calls *goToNextSlide()* each time. Note that it needs
+     * to know the *id* of the presentation, so keep *id* (above)
+     * matched with the function call.
+     *
+     * The timer starts when the presentation is activated; you could
+     * also set *running* to true, but that might cost extra resources.
+     */
+    Timer {
+        interval: 1000
+        running: presentation.activatedInCalamares
+        repeat: true
+        onTriggered: presentation.goToNextSlide()
+    }
+
+    /* These functions are called when the presentation starts and
+     * ends, respectively. They could be used to start the timer,
+     * but that is done automatically through *activatedInCalamares*,
+     * so there's nothing **to** do.
+     *
+     * Leaving these functions out is fine, although Calamares will
+     * complain that they are missing, then.
+     */
+    function onActivate() { }
+    function onLeave() { }
+
+
+    /* A presentation is an Item: it has no visual appearance at all.
+     * Give it a background, which fills the whole area of the presentation.
+     * Setting *z* to a low value places this rectangle **behind** other
+     * things in the presentation -- which is correct for a background.
+     *
+     * This uses the background set in the styles section of `branding.desc`.
+     */
+    Rectangle {
+        id: mybackground
+        anchors.fill: parent
+        color: Branding.styleString(Branding.SidebarBackground)
+        z: -1
+    }
+
+    /* The *ImageSlide* is a component unique to this branding directory.
+     * The QML file `ImageSlide.qml` can be stored alongside `show.qml`
+     * and it will be loaded on-demand. See the documentation in that
+     * file for details, but it comes down to this: for each *ImageSlide*,
+     * set *src* to a suitable value (an image path in this directory)
+     * and that will be displayed.
+     */
+    ImageSlide {
+        src: "slide1.png"
+    }
+
+    ImageSlide {
+        src: "slide2.png"
+    }
+
+    ImageSlide {
+        src: "slide3.png"
+    }
+}
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/slide1.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/slide1.png
new file mode 100644
index 0000000000000000000000000000000000000000..393ee2c5a6ba16fe8aede1a55fcc8c8f3adb5285
GIT binary patch
literal 7170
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
PKy!JXu6{1-oD!M<8x&T^

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/slide2.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/slide2.png
new file mode 100644
index 0000000000000000000000000000000000000000..810609636929d41ce44c1d4e081311550225a699
GIT binary patch
literal 31434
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
a)-74vShwFfB+S6Tz~JfX=d#Wzp$Py{A;?Ss

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/slide3.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/image-slideshow/slide3.png
new file mode 100644
index 0000000000000000000000000000000000000000..c448fb19ac6bf213ef298c66d39d4996b33c2417
GIT binary patch
literal 32172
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

literal 0
HcmV?d00001

