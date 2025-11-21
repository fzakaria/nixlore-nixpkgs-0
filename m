From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reproducible builds: QML cachegen
Date: Fri, 21 Nov 2025 10:25:08 +0000
Message-ID: <463706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463706
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt's QML AOT compiler qmlcachegen generates inconsistent symbol tables across rebuilds.

We have tested that this affects the reproducibility of a number of our qt/kde packages by building them without QML cachegen using the cmake flag `-DQT_QML_NO_CACHEGEN=TRUE`.

~Looks like when it encounters Math.floor(), it sometimes optimizes it to use the C standard library floor() function, but not always.~ (see below)

See related:
* https://bugreports.qt.io/browse/QTBUG-121643
* https://bugreports.qt.io/browse/QTBUG-115159

And this is likely https://bugreports.qt.io/browse/QTBUG-137440

We don't want to disable QML caches, it'd be great to help get this fixed upstream.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463706
