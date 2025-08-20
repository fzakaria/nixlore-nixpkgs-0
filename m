From: "yuanw" <me@yuanwang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add PyQt6.QtWebChannel
Date: Wed, 20 Aug 2025 01:27:58 +0000
Message-ID: <435143.patch.2dff4ff66c7a@nixpkgs.nixlore.dev>
In-Reply-To: <435143@nixpkgs.nixlore.dev>
References: <435143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435143/commits/2dff4ff66c7a885c22729bd373cf2edebe68808d
X-GitHub-Login: yuanw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/6.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index 8671534aa7a1..a40f5d812798 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -15,6 +15,7 @@
   mesa,
   withMultimedia ? true,
   withWebSockets ? true,
+  withWebChannel ? true,
   withLocation ? true,
   # Not currently part of PyQt6
   #, withConnectivity ? true
@@ -119,6 +120,7 @@ buildPythonPackage rec {
     ]
     # ++ lib.optional withConnectivity qtconnectivity
     ++ lib.optional withWebSockets qtwebsockets
+    ++ lib.optional withWebChannel qtwebchannel
     ++ lib.optional withLocation qtlocation
     ++ lib.optional withSerialPort qtserialport;
 
@@ -146,6 +148,7 @@ buildPythonPackage rec {
     "PyQt6.QtQuick"
   ]
   ++ lib.optional withWebSockets "PyQt6.QtWebSockets"
+  ++ lib.optional withWebChannel "PyQt6.QtWebChannel"
   ++ lib.optional withMultimedia "PyQt6.QtMultimedia"
   # ++ lib.optional withConnectivity "PyQt6.QtConnectivity"
   ++ lib.optional withLocation "PyQt6.QtPositioning"
