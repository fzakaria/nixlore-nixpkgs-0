From: "davidsierradz" <davidsierradz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qgnomeplatform
Date: Fri, 24 Oct 2025 01:06:51 +0000
Message-ID: <454910.c3440182593@nixpkgs.nixlore.dev>
In-Reply-To: <454910@nixpkgs.nixlore.dev>
References: <454910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454910#issuecomment-3440182593
X-GitHub-Login: davidsierradz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kind of similar to [copyq: 11.0.0 -> 13.0.0 by davidsierradz · Pull Request #454590 · NixOS/nixpkgs](https://github.com/NixOS/nixpkgs/pull/454590), according to [Qt::GuiPrivate: target not found : r/QtFramework](https://www.reddit.com/r/QtFramework/comments/1o42h63/qtguiprivate_target_not_found/) I tried the following patch without success:

```patch
diff --git a/CMakeLists.txt b/CMakeLists.txt
index cc0b067..2c9d191 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -26,7 +26,7 @@ include(GNUInstallDirs)
 include(FeatureSummary)
 
 if (USE_QT6)
-    find_package(QT NAMES Qt6 COMPONENTS Core DBus Gui Widgets REQUIRED)
+    find_package(QT NAMES Qt6 COMPONENTS Core DBus Gui Widgets REQUIRED GuiPrivate)
 else()
-    find_package(QT NAMES Qt5 COMPONENTS Core DBus Gui Widgets REQUIRED)
+    find_package(QT NAMES Qt5 COMPONENTS Core DBus Gui Widgets REQUIRED GuiPrivate)
 endif()
-- 
2.51.0
```

Should we ask upstream?
