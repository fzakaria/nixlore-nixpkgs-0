From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collabora-desktop: fix build
Date: Fri, 16 Oct 2026 08:59:12 +0000
Message-ID: <574767.patch.c2342c171205@nixpkgs.nixlore.dev>
In-Reply-To: <574767@nixpkgs.nixlore.dev>
References: <574767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574767/commits/c2342c1712050f1992040c8f6dc04ff92cdb5175
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash - high)
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../0002-fix-coda-qt-link.patch               | 41 +++++++++++++++++++
 pkgs/by-name/co/collabora-desktop/package.nix |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/co/collabora-desktop/0002-fix-coda-qt-link.patch

diff --git a/pkgs/by-name/co/collabora-desktop/0002-fix-coda-qt-link.patch b/pkgs/by-name/co/collabora-desktop/0002-fix-coda-qt-link.patch
new file mode 100644
index 000000000000..be04d46eabb3
--- /dev/null
+++ b/pkgs/by-name/co/collabora-desktop/0002-fix-coda-qt-link.patch
@@ -0,0 +1,41 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: phanirithvij <phanirithvij2000@gmail.com>
+Date: Fri, 16 Oct 2026 13:30:00 +0530
+Subject: [PATCH] coda-qt: fix undefined references when linking
+
+Include HttpRequest.cpp in coda-qt build sources and compile
+StreamSocket::send(http::Request&) when QTAPP is defined, resolving
+undefined references to http::Response::readData and
+StreamSocket::send(http::Request&).
+---
+ net/Socket.cpp | 2 +-
+ qt/Makefile.am | 1 +
+ 2 files changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/net/Socket.cpp b/net/Socket.cpp
+index 28e833f..eb4b304 100644
+--- a/net/Socket.cpp
++++ b/net/Socket.cpp
+@@ -1148,7 +1148,7 @@ bool StreamSocket::send(const http::Response& response)
+     return false;
+ }
+ 
+-#if !MOBILEAPP
++#if !MOBILEAPP || defined(QTAPP)
+ bool StreamSocket::send(http::Request& request)
+ {
+     if (request.writeData(_outBuffer, getSendBufferCapacity()))
+diff --git a/qt/Makefile.am b/qt/Makefile.am
+index 2132e48..5e36879 100644
+--- a/qt/Makefile.am
++++ b/qt/Makefile.am
+@@ -53,6 +53,7 @@ cmake_list= \
+             ../kit/LogUI.cpp \
+             ../kit/KitWebSocket.cpp \
+             ../net/FakeSocket.cpp \
++            ../net/HttpRequest.cpp \
+             ../net/Socket.cpp \
+             ../wsd/ClientSession.cpp \
+             ../wsd/DocumentBroker.cpp \
+-- 
+2.47.0
diff --git a/pkgs/by-name/co/collabora-desktop/package.nix b/pkgs/by-name/co/collabora-desktop/package.nix
index 89ba894a44aa..8ccdd67a31b0 100644
--- a/pkgs/by-name/co/collabora-desktop/package.nix
+++ b/pkgs/by-name/co/collabora-desktop/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # permissions fix for templates
     ./0001-template-copy-permissions-fix.patch
+    # fix linking coda-qt (undefined references to http::Response::readData and StreamSocket::send)
+    ./0002-fix-coda-qt-link.patch
   ];
 
   postPatch = ''
