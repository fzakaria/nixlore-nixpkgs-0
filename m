From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Sun, 18 Jan 2026 03:12:05 +0000
Message-ID: <478650.c3764847092@nixpkgs.nixlore.dev>
In-Reply-To: <478650@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#issuecomment-3764847092
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can open guitar pro file and audio works after two changes:

~~qtWrapperArgs~~
```
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
    # Ensure QML modules (QtQuick.*) are discoverable on macOS.
    "--prefix QML2_IMPORT_PATH : ${
      lib.makeSearchPath "lib/qt-5.15.18/qml" [
        qt5.qtdeclarative.bin
        qt5.qtquickcontrols2.bin
        qt5.qtgraphicaleffects
      ]
    }"
  ]
```
```patch
diff --git a/mscore/qml/msqmlengine.cpp b/mscore/qml/msqmlengine.cpp
index 77c94b593c..ffd066d41d 100644
--- a/mscore/qml/msqmlengine.cpp
+++ b/mscore/qml/msqmlengine.cpp
@@ -37,9 +37,9 @@ MsQmlEngine::MsQmlEngine(QObject* parent)
       setImportPathList(importPaths);
 #endif
 #ifdef Q_OS_MAC
-      QStringList importPaths;
+      QStringList importPaths = importPathList();
       QDir dir(mscoreGlobalShare + QString("/qml"));
-      importPaths.append(dir.absolutePath());
+      importPaths.prepend(dir.absolutePath());
       setImportPathList(importPaths);
 #endif
       }
```
https://github.com/user-attachments/assets/b216d378-802d-47d2-a117-af07f51f150f
