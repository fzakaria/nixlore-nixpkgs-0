From: "Cow" <cow@cowingtonpost.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ergochat: 2.17.0 -> 2.19.1
Date: Sun, 16 Aug 2026 06:33:36 +0000
Message-ID: <553229.patch.9b37ccf1038b@nixpkgs.nixlore.dev>
In-Reply-To: <553229@nixpkgs.nixlore.dev>
References: <553229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553229/commits/9b37ccf1038baf278c46326e7a8421e8933b531e
X-GitHub-Login: codec0w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../er/ergochat/0001-Fix-systemd-reload.patch | 59 +++++++++++++++++++
 pkgs/by-name/er/ergochat/package.nix          | 25 +++++++-
 2 files changed, 82 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/er/ergochat/0001-Fix-systemd-reload.patch

diff --git a/pkgs/by-name/er/ergochat/0001-Fix-systemd-reload.patch b/pkgs/by-name/er/ergochat/0001-Fix-systemd-reload.patch
new file mode 100644
index 000000000000..113a8cde1a4c
--- /dev/null
+++ b/pkgs/by-name/er/ergochat/0001-Fix-systemd-reload.patch
@@ -0,0 +1,59 @@
+diff --git a/vendor/github.com/okzk/sdnotify/notify.go b/vendor/github.com/okzk/sdnotify/notify.go
+index f7d70e0d..8133617e 100644
+--- a/vendor/github.com/okzk/sdnotify/notify.go
++++ b/vendor/github.com/okzk/sdnotify/notify.go
+@@ -7,3 +7,8 @@ func SdNotify(state string) error {
+ 	// do nothing
+ 	return nil
+ }
++
++func Reloading() error {
++	return nil
++}
++
+diff --git a/vendor/github.com/okzk/sdnotify/notify_linux.go b/vendor/github.com/okzk/sdnotify/notify_linux.go
+index 91d1efac..e31e823b 100644
+--- a/vendor/github.com/okzk/sdnotify/notify_linux.go
++++ b/vendor/github.com/okzk/sdnotify/notify_linux.go
+@@ -1,8 +1,11 @@
+ package sdnotify
+ 
+ import (
++	"fmt"
+ 	"net"
+ 	"os"
++
++	"golang.org/x/sys/unix"
+ )
+ 
+ // SdNotify sends a specified string to the systemd notification socket.
+@@ -21,3 +24,13 @@ func SdNotify(state string) error {
+ 	_, err = conn.Write([]byte(state))
+ 	return err
+ }
++
++func Reloading() error {
++	var ts unix.Timespec
++	if err := unix.ClockGettime(unix.CLOCK_MONOTONIC, &ts); err != nil {
++		return fmt.Errorf("getting monotonic time: %w", err)
++	}
++	nsecs := ts.Sec*1e09 + ts.Nsec
++	return SdNotify(fmt.Sprintf("RELOADING=1\nMONOTONIC_USEC=%d",
++		nsecs/1000))
++}
+diff --git a/vendor/github.com/okzk/sdnotify/util.go b/vendor/github.com/okzk/sdnotify/util.go
+index 71e1e928..0ee19d67 100644
+--- a/vendor/github.com/okzk/sdnotify/util.go
++++ b/vendor/github.com/okzk/sdnotify/util.go
+@@ -18,11 +18,6 @@ func Stopping() error {
+ 	return SdNotify("STOPPING=1")
+ }
+ 
+-// Reloading sends RELOADING=1 to the systemd notify socket.
+-func Reloading() error {
+-	return SdNotify("RELOADING=1")
+-}
+-
+ // Errno sends ERRNO=? to the systemd notify socket.
+ func Errno(errno int) error {
+ 	return SdNotify(fmt.Sprintf("ERRNO=%d", errno))
diff --git a/pkgs/by-name/er/ergochat/package.nix b/pkgs/by-name/er/ergochat/package.nix
index 8d1a538e5e8e..8586579a58d5 100644
--- a/pkgs/by-name/er/ergochat/package.nix
+++ b/pkgs/by-name/er/ergochat/package.nix
@@ -3,19 +3,40 @@
   fetchFromGitHub,
   lib,
   nixosTests,
+
+  mysqlSupport ? true,
+  postgresqlSupport ? true,
+  sqliteSupport ? true,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "ergo";
-  version = "2.17.0";
+  version = "2.19.1";
 
   src = fetchFromGitHub {
     owner = "ergochat";
     repo = "ergo";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-ajLecAgE74Et7XRGtpGoA9DAcSzBEtRzLm47nHn1Amo=";
+    sha256 = "sha256-yzGLOpECalSOv1zBpVkyDlHGaHSsQNsAoNa2jgLpsgM=";
   };
 
+  tags = [
+    "i18n"
+  ]
+  ++ lib.optional mysqlSupport "mysql"
+  ++ lib.optional postgresqlSupport "postgresql"
+  ++ lib.optional sqliteSupport "sqlite";
+
+  patches = [
+    # Fix systemd reload notifications
+    ./0001-Fix-systemd-reload.patch
+  ];
+
+  ldflags = [
+    "-X main.commit=${finalAttrs.src.rev}"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
   vendorHash = null;
 
   passthru.tests.ergochat = nixosTests.ergochat;
