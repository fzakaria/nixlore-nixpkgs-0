From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal: apply patch to fix graphical-session.target regression
Date: Mon, 03 Aug 2026 10:36:58 +0000
Message-ID: <548762.patch.4ba561388760@nixpkgs.nixlore.dev>
In-Reply-To: <548762@nixpkgs.nixlore.dev>
References: <548762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548762/commits/4ba561388760a6fdfe376cbef28613b4366161ab
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xdg-desktop-portal.service` doesn't start anymore on desktops which do
not use `graphical-session.target`.
See https://github.com/flatpak/xdg-desktop-portal/issues/1983#issuecomment-4651275776
---
 .../allow-no-graphical-session-target.patch   | 36 +++++++++++++++++++
 .../by-name/xd/xdg-desktop-portal/package.nix |  3 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/xd/xdg-desktop-portal/allow-no-graphical-session-target.patch

diff --git a/pkgs/by-name/xd/xdg-desktop-portal/allow-no-graphical-session-target.patch b/pkgs/by-name/xd/xdg-desktop-portal/allow-no-graphical-session-target.patch
new file mode 100644
index 000000000000..76a822bf4ca7
--- /dev/null
+++ b/pkgs/by-name/xd/xdg-desktop-portal/allow-no-graphical-session-target.patch
@@ -0,0 +1,36 @@
+From 77e837f0034d1b9237e09244fb17fed81c9c9e45 Mon Sep 17 00:00:00 2001
+From: Alessandro Astone <alessandro.astone@canonical.com>
+Date: Sun, 29 Mar 2026 23:10:03 +0200
+Subject: [PATCH] Allow service's start even if graphical-session is not
+ reached
+
+While this is not ideal, we need to support desktop environments that do not
+bind to graphical-session.target, at least as a temporary measure.
+
+We keep the After=graphical-session.target stanza, since 'After' will only
+affect the ordering of start operations if both are queued up to start, while
+it is a no-op if graphical-session.target is not pending start.
+
+This partially reverts commit 4d284de29d1d0740c9b80b634631a8f253287680.
+
+Resolves: https://github.com/flatpak/xdg-desktop-portal/issues/1983
+Bug-Fedora: https://bugzilla.redhat.com/show_bug.cgi?id=2481764
+Bug-Ubuntu: https://launchpad.net/bugs/2144855
+---
+ desktop-portal/xdg-desktop-portal.service.in | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/src/xdg-desktop-portal.service.in b/src/xdg-desktop-portal.service.in
+index 1029f5901..d7a9e8b55 100644
+--- a/src/xdg-desktop-portal.service.in
++++ b/src/xdg-desktop-portal.service.in
+@@ -4,7 +4,8 @@
+ [Unit]
+ Description=Portal service
+ PartOf=graphical-session.target
+-Requisite=graphical-session.target
++Requires=dbus.service
++After=dbus.service
+ After=graphical-session.target
+ 
+ [Service]
diff --git a/pkgs/by-name/xd/xdg-desktop-portal/package.nix b/pkgs/by-name/xd/xdg-desktop-portal/package.nix
index 04cf5343259d..10086dd1f251 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal/package.nix
@@ -81,6 +81,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Allow installing installed tests to a separate output.
     ./installed-tests-path.patch
+
+    # See https://github.com/flatpak/xdg-desktop-portal/issues/1983#issuecomment-4651275776
+    ./allow-no-graphical-session-target.patch
   ];
 
   nativeBuildInputs = [
