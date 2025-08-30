From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.breeze-icons: sort generated qrc for reproducibility
Date: Sat, 30 Aug 2025 08:17:18 +0000
Message-ID: <438547.patch.f9108f83c7b4@nixpkgs.nixlore.dev>
In-Reply-To: <438547@nixpkgs.nixlore.dev>
References: <438547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438547/commits/f9108f83c7b4ba747b38514c3199f7312ae0b329
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #409153
---
 pkgs/kde/frameworks/breeze-icons/default.nix  |  6 ++
 .../breeze-icons/reproducible-builds.patch    | 61 +++++++++++++++++++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/kde/frameworks/breeze-icons/reproducible-builds.patch

diff --git a/pkgs/kde/frameworks/breeze-icons/default.nix b/pkgs/kde/frameworks/breeze-icons/default.nix
index 43dd077fe533..4158ce1f365d 100644
--- a/pkgs/kde/frameworks/breeze-icons/default.nix
+++ b/pkgs/kde/frameworks/breeze-icons/default.nix
@@ -12,6 +12,12 @@ mkKdeDerivation {
     libxml2
   ];
 
+  patches = [
+    # https://bugs.kde.org/show_bug.cgi?id=508718
+    # https://invent.kde.org/frameworks/breeze-icons/-/merge_requests/496
+    ./reproducible-builds.patch
+  ];
+
   # This package contains an SVG icon theme and an API forcing its use
   extraPropagatedBuildInputs = [
     qtsvg
diff --git a/pkgs/kde/frameworks/breeze-icons/reproducible-builds.patch b/pkgs/kde/frameworks/breeze-icons/reproducible-builds.patch
new file mode 100644
index 000000000000..a6394dbcaea0
--- /dev/null
+++ b/pkgs/kde/frameworks/breeze-icons/reproducible-builds.patch
@@ -0,0 +1,61 @@
+diff --git a/src/tools/qrcAlias.cpp b/src/tools/qrcAlias.cpp
+index 86b648ba..ac34a168 100644
+--- a/src/tools/qrcAlias.cpp
++++ b/src/tools/qrcAlias.cpp
+@@ -136,16 +136,10 @@ static QString resolveWindowsGitLink(const QString &path, const QString &fileNam
+  */
+ static void generateQRCAndCheckInputs(const QStringList &indirs, const QString &outfile)
+ {
+-    QFile out(outfile);
+-    if (!out.open(QIODevice::WriteOnly)) {
+-        qFatal() << "Failed to create" << outfile;
+-    }
+-    out.write("<!DOCTYPE RCC><RCC version=\"1.0\">\n");
+-    out.write("<qresource>\n");
+-
+     // loop over the inputs, remember if we do look at generated stuff for checks
+     bool generatedIcons = false;
+     QSet<QString> checkedFiles, filesInResource;
++    QList<QString> lines;
+     bool themeFileFound = false, icons24Seen = false;
+     for (const auto &indir : indirs) {
+         // go to input dir to have proper relative paths
+@@ -155,7 +149,7 @@ static void generateQRCAndCheckInputs(const QStringList &indirs, const QString &
+ 
+         // we look at all interesting files in the indir and create a qrc with resolved symlinks
+         // we need QDir::System to get broken links for checking
+-        QDirIterator it(QStringLiteral("."), {QStringLiteral("*.theme"), QStringLiteral("*.svg")}, QDir::Files | QDir::System, QDirIterator::Subdirectories);
++	QDirIterator it(QStringLiteral("."), {QStringLiteral("*.theme"), QStringLiteral("*.svg")}, QDir::Files | QDir::System, QDirIterator::Subdirectories);
+         while (it.hasNext()) {
+             // ensure nice path without ./ and Co.
+             const auto file = QDir::current().relativeFilePath(it.next());
+@@ -217,8 +211,7 @@ static void generateQRCAndCheckInputs(const QStringList &indirs, const QString &
+                 themeFileFound = true;
+             }
+ 
+-            // write the one alias to file entry
+-            out.write(QStringLiteral("    <file alias=\"%1\">%2</file>\n").arg(file, fullPath).toUtf8());
++            lines.append(QStringLiteral("    <file alias=\"%1\">%2</file>\n").arg(file, fullPath));
+ 
+             // remember for checks below
+             filesInResource.insert(file);
+@@ -231,6 +224,19 @@ static void generateQRCAndCheckInputs(const QStringList &indirs, const QString &
+         generatedIcons = true;
+     }
+ 
++    // Write the resource file
++    QFile out(outfile);
++    if (!out.open(QIODevice::WriteOnly)) {
++        qFatal() << "Failed to create" << outfile;
++    }
++    out.write("<!DOCTYPE RCC><RCC version=\"1.0\">\n");
++    out.write("<qresource>\n");
++
++    std::sort(lines.begin(), lines.end());
++    for (const auto &line : lines) {
++        out.write(line.toUtf8());
++    }
++
+     out.write("</qresource>\n");
+     out.write("</RCC>\n");
+ 
