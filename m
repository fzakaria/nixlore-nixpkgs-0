From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olive-editor: fix build with qt-6.10.1+
Date: Mon, 04 May 2026 05:32:57 +0000
Message-ID: <516337.patch.b70b43259005@nixpkgs.nixlore.dev>
In-Reply-To: <516337@nixpkgs.nixlore.dev>
References: <516337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516337/commits/b70b432590051f40b2e9f0915fbe359fb00139f3
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...e-editor-fix-qstring-arg-scoped-enum.patch | 26 +++++++++++++++++++
 pkgs/by-name/ol/olive-editor/package.nix      |  4 +++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ol/olive-editor/olive-editor-fix-qstring-arg-scoped-enum.patch

diff --git a/pkgs/by-name/ol/olive-editor/olive-editor-fix-qstring-arg-scoped-enum.patch b/pkgs/by-name/ol/olive-editor/olive-editor-fix-qstring-arg-scoped-enum.patch
new file mode 100644
index 000000000000..4c0f1d724850
--- /dev/null
+++ b/pkgs/by-name/ol/olive-editor/olive-editor-fix-qstring-arg-scoped-enum.patch
@@ -0,0 +1,26 @@
+diff --git a/app/render/videoparams.cpp b/app/render/videoparams.cpp
+index 742e01227..7cac394b3 100644
+--- a/app/render/videoparams.cpp
++++ b/app/render/videoparams.cpp
+@@ -226,7 +226,7 @@ QString VideoParams::GetFormatName(PixelFormat format)
+     break;
+   }
+ 
+-  return QCoreApplication::translate("VideoParams", "Unknown (0x%1)").arg(format, 0, 16);
++  return QCoreApplication::translate("VideoParams", "Unknown (0x%1)").arg(static_cast<int>(format), 0, 16);
+ }
+ 
+ int VideoParams::GetDividerForTargetResolution(int src_width, int src_height, int dst_width, int dst_height)
+diff --git a/app/ui/humanstrings.cpp b/app/ui/humanstrings.cpp
+index 6a52a9ccb..96e5c3fb3 100644
+--- a/app/ui/humanstrings.cpp
++++ b/app/ui/humanstrings.cpp
+@@ -60,7 +60,7 @@ QString HumanStrings::FormatToString(const SampleFormat &f)
+     break;
+   }
+ 
+-  return QCoreApplication::translate("AudioParams", "Unknown (0x%1)").arg(f, 1, 16);
++  return QCoreApplication::translate("AudioParams", "Unknown (0x%1)").arg(static_cast<int>(f), 1, 16);
+ }
+ 
+ }
diff --git a/pkgs/by-name/ol/olive-editor/package.nix b/pkgs/by-name/ol/olive-editor/package.nix
index 09d1b26ac1df..0e2efaf2d34c 100644
--- a/pkgs/by-name/ol/olive-editor/package.nix
+++ b/pkgs/by-name/ol/olive-editor/package.nix
@@ -62,6 +62,10 @@ stdenv.mkDerivation {
     # https://github.com/KDAB/KDDockWidgets/pull/615
     # https://github.com/KDAB/KDDockWidgets/commit/f2b50fff29bd4b49acdfed3ed8fc42eb0a502032
     ./olive-editor-kddockwidgets-fix-build-with-qt-6_10.patch
+
+    # Fix QString::arg() with scope enums for qt-6.10.1+
+    # https://github.com/olive-editor/olive/pull/2401
+    ./olive-editor-fix-qstring-arg-scoped-enum.patch
   ];
 
   # https://github.com/olive-editor/olive/issues/2200
