From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] merkaartor: fix desktop icon
Date: Sat, 07 Nov 2026 10:51:59 +0000
Message-ID: <584377.patch.a74230f329fd@nixpkgs.nixlore.dev>
In-Reply-To: <584377@nixpkgs.nixlore.dev>
References: <584377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584377/commits/a74230f329fd12bbabb78c53d52b780947e2cc9a
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch fixes `app_id` under Wayland for runtime desktop icon. Previously
`WAYLAND_DEBUG=client merkaartor |& grep app_id` would show `"org.merkaartor."`
---
 .../me/merkaartor/desktop-filename.patch        | 17 +++++++++++++++++
 pkgs/by-name/me/merkaartor/package.nix          |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/me/merkaartor/desktop-filename.patch

diff --git a/pkgs/by-name/me/merkaartor/desktop-filename.patch b/pkgs/by-name/me/merkaartor/desktop-filename.patch
new file mode 100644
index 000000000000..b34d2070faff
--- /dev/null
+++ b/pkgs/by-name/me/merkaartor/desktop-filename.patch
@@ -0,0 +1,17 @@
+diff --git i/src/Main.cpp w/src/Main.cpp
+index 76ad20da..b8cad3d3 100644
+--- i/src/Main.cpp
++++ w/src/Main.cpp
+@@ -129,6 +129,7 @@ int main(int argc, char** argv)
+ 
+     QCoreApplication::setOrganizationName("Merkaartor");
+     QCoreApplication::setOrganizationDomain("merkaartor.org");
++    QGuiApplication::setDesktopFileName("org.merkaartor.merkaartor");
+ #ifdef FRISIUS_BUILD
+     QCoreApplication::setApplicationName("Frisius");
+ #else
+@@ -294,4 +295,3 @@ int main(int argc, char** argv)
+ 
+     return x;
+ }
+-
diff --git a/pkgs/by-name/me/merkaartor/package.nix b/pkgs/by-name/me/merkaartor/package.nix
index 2e8562f0bb99..14e2eb697d4d 100644
--- a/pkgs/by-name/me/merkaartor/package.nix
+++ b/pkgs/by-name/me/merkaartor/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/openstreetmap/merkaartor/commit/28cca84e9f5db0aaba87c2084ed32f9677598823.diff";
       hash = "sha256-so0La5djYhWF6NqLpShWa3vGl5A2jkS3Xwg5Pe1yse4=";
     })
+    # calls `app.setDesktopFileName` - distros that don't wrap the binary apparently don't need this.
+    ./desktop-filename.patch
   ];
 
   # protobuf's headers pull in abseil, and the abseil in nixpkgs is built as
