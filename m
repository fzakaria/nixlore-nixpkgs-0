From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyqt6: fix QtMultimediaWidgets
Date: Mon, 08 Sep 2025 00:44:40 +0000
Message-ID: <441080.patch.b52064b30972@nixpkgs.nixlore.dev>
In-Reply-To: <441080@nixpkgs.nixlore.dev>
References: <441080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441080/commits/b52064b30972620345ee22170bb05403d2ab0450
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QtMultimediaWidgets wasn't built due to a link error as QtMultimedia was
missing from buildInputs.
---
 pkgs/development/python-modules/pyqt/6.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index 8671534aa7a1..492550a0eded 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -118,6 +118,7 @@ buildPythonPackage rec {
       qtquicktimeline
     ]
     # ++ lib.optional withConnectivity qtconnectivity
+    ++ lib.optional withMultimedia qtmultimedia
     ++ lib.optional withWebSockets qtwebsockets
     ++ lib.optional withLocation qtlocation
     ++ lib.optional withSerialPort qtserialport;
