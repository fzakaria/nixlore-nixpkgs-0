From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qelectrotech: fix Qt-only build
Date: Sun, 21 Jun 2026 16:33:10 +0000
Message-ID: <533961.patch.9fe261e598b8@nixpkgs.nixlore.dev>
In-Reply-To: <533961@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961/commits/9fe261e598b815ccc6883478302fe8d3a80e1507
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep BUILD_WITH_KF5=OFF and add small Qt-only replacements for the remaining KF5 color widget uses.

Also install resources from the source tree because the CMake hook builds out of source.

Closes #532690

Assisted-by: pi coding agent / Mika (OpenAI GPT-5.5)
---
 pkgs/by-name/qe/qelectrotech/package.nix      |  15 +-
 .../qe/qelectrotech/qt-color-widgets.patch    | 168 ++++++++++++++++++
 2 files changed, 177 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/qe/qelectrotech/qt-color-widgets.patch

diff --git a/pkgs/by-name/qe/qelectrotech/package.nix b/pkgs/by-name/qe/qelectrotech/package.nix
index 7b05c2dec4c5..2112a1f26c2e 100644
--- a/pkgs/by-name/qe/qelectrotech/package.nix
+++ b/pkgs/by-name/qe/qelectrotech/package.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation rec {
   patches = [
     # stripped down version of https://codeberg.org/gentoo/gentoo/src/branch/master/sci-electronics/qelectrotech/files/qelectrotech-0.90_pre20250820-cmake.patch
     ./system-pugixml.patch
+    # Manual 0.100-compatible backport of the Qt-only color widget fallback from
+    # https://github.com/qelectrotech/qelectrotech-source-mirror/pull/533.
+    ./qt-color-widgets.patch
   ];
 
   # fix wrong cmake conditional
@@ -65,16 +68,16 @@ stdenv.mkDerivation rec {
 
     install -Dm555 qelectrotech $out/bin/qelectrotech
 
-    install -Dm444 -t $out/share/applications misc/qelectrotech.desktop
+    install -Dm444 -t $out/share/applications ../misc/org.qelectrotech.qelectrotech.desktop
 
     mkdir -p $out/share/qelectrotech
-    cp -r elements $out/share/qelectrotech
-    cp -r titleblocks $out/share/qelectrotech
-    cp -r lang $out/share/qelectrotech
-    cp -r examples $out/share/qelectrotech
+    cp -r ../elements $out/share/qelectrotech
+    cp -r ../titleblocks $out/share/qelectrotech
+    cp -r ../lang $out/share/qelectrotech
+    cp -r ../examples $out/share/qelectrotech
 
     mkdir -p $out/share/icons/hicolor
-    cp -r ico $out/share/icons/hicolor
+    cp -r ../ico $out/share/icons/hicolor
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/qe/qelectrotech/qt-color-widgets.patch b/pkgs/by-name/qe/qelectrotech/qt-color-widgets.patch
new file mode 100644
index 000000000000..f8b9fb9f9506
--- /dev/null
+++ b/pkgs/by-name/qe/qelectrotech/qt-color-widgets.patch
@@ -0,0 +1,168 @@
+diff --git a/cmake/qet_compilation_vars.cmake b/cmake/qet_compilation_vars.cmake
+index 84d7dce..c8a7d53 100644
+--- a/cmake/qet_compilation_vars.cmake
++++ b/cmake/qet_compilation_vars.cmake
+@@ -710,6 +710,15 @@ set(QET_SRC_FILES
+   ${QET_DIR}/sources/xml/terminalstripitemxml.h
+   )
+
++if(NOT BUILD_WITH_KF5)
++  list(APPEND QET_SRC_FILES
++    ${QET_DIR}/sources/ui/kcolorbutton.cpp
++    ${QET_DIR}/sources/ui/kcolorbutton.h
++    ${QET_DIR}/sources/ui/kcolorcombo.cpp
++    ${QET_DIR}/sources/ui/kcolorcombo.h
++  )
++endif()
++
+ set(TS_FILES
+   ${QET_DIR}/lang/qet_ar.ts
+   ${QET_DIR}/lang/qet_ca.ts
+diff --git a/sources/ui/kcolorbutton.cpp b/sources/ui/kcolorbutton.cpp
+new file mode 100644
+index 0000000..c778100
+--- /dev/null
++++ b/sources/ui/kcolorbutton.cpp
+@@ -0,0 +1,45 @@
++#include "kcolorbutton.h"
++
++#include <QColorDialog>
++#include <QPalette>
++
++KColorButton::KColorButton(QWidget *parent) :
++	QPushButton{parent},
++	m_color{Qt::black}
++{
++	connect(this, &QPushButton::clicked, this, &KColorButton::chooseColor);
++	updateButton();
++}
++
++QColor KColorButton::color() const
++{
++	return m_color;
++}
++
++void KColorButton::setColor(const QColor &color)
++{
++	m_color = color;
++	updateButton();
++}
++
++void KColorButton::chooseColor()
++{
++	const auto selected = QColorDialog::getColor(m_color, this);
++	if (!selected.isValid() || selected == m_color) {
++		return;
++	}
++
++	m_color = selected;
++	updateButton();
++	emit changed(m_color);
++}
++
++void KColorButton::updateButton()
++{
++	setText(m_color.isValid() ? m_color.name() : QString{});
++	auto pal = palette();
++	pal.setColor(QPalette::Button, m_color.isValid() ? m_color : QPalette{}.color(QPalette::Button));
++	setAutoFillBackground(true);
++	setPalette(pal);
++	update();
++}
+diff --git a/sources/ui/kcolorbutton.h b/sources/ui/kcolorbutton.h
+new file mode 100644
+index 0000000..a30c077
+--- /dev/null
++++ b/sources/ui/kcolorbutton.h
+@@ -0,0 +1,31 @@
++#ifndef QET_KCOLORBUTTON_H
++#define QET_KCOLORBUTTON_H
++
++#include <QColor>
++#include <QPushButton>
++
++class KColorButton : public QPushButton
++{
++	Q_OBJECT
++
++	public:
++		explicit KColorButton(QWidget *parent = nullptr);
++
++		QColor color() const;
++
++	public slots:
++		void setColor(const QColor &color);
++
++	signals:
++		void changed(const QColor &color);
++
++	private slots:
++		void chooseColor();
++
++	private:
++		void updateButton();
++
++		QColor m_color;
++};
++
++#endif // QET_KCOLORBUTTON_H
+diff --git a/sources/ui/kcolorcombo.cpp b/sources/ui/kcolorcombo.cpp
+new file mode 100644
+index 0000000..c0ac10d
+--- /dev/null
++++ b/sources/ui/kcolorcombo.cpp
+@@ -0,0 +1,27 @@
++#include "kcolorcombo.h"
++
++#include <QVariant>
++
++KColorCombo::KColorCombo(QWidget *parent) :
++	QComboBox{parent}
++{
++	connect(this, QOverload<int>::of(&QComboBox::activated), this, [this](int index) {
++		emit activated(itemData(index).value<QColor>());
++	});
++}
++
++void KColorCombo::setColors(const QList<QColor> &colors)
++{
++	clear();
++	for (const auto &color : colors) {
++		addItem(color.name(), color);
++	}
++}
++
++QColor KColorCombo::color(int index) const
++{
++	if (index < 0 || index >= count()) {
++		return {};
++	}
++	return itemData(index).value<QColor>();
++}
+diff --git a/sources/ui/kcolorcombo.h b/sources/ui/kcolorcombo.h
+new file mode 100644
+index 0000000..ca8f1c9
+--- /dev/null
++++ b/sources/ui/kcolorcombo.h
+@@ -0,0 +1,21 @@
++#ifndef QET_KCOLORCOMBO_H
++#define QET_KCOLORCOMBO_H
++
++#include <QColor>
++#include <QComboBox>
++
++class KColorCombo : public QComboBox
++{
++	Q_OBJECT
++
++	public:
++		explicit KColorCombo(QWidget *parent = nullptr);
++
++		void setColors(const QList<QColor> &colors);
++		QColor color(int index) const;
++
++	signals:
++		void activated(const QColor &color);
++};
++
++#endif // QET_KCOLORCOMBO_H
