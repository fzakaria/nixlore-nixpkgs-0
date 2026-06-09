From: =?utf-8?q?Bruno_Adel=C3=A9?= <brunoadele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] nixos/facter: ignore unsupported udev buses in VM tests
Date: Tue, 09 Jun 2026 16:49:48 +0000
Message-ID: <530006.patch.905d2a990a0c@nixpkgs.nixlore.dev>
In-Reply-To: <530006@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006/commits/905d2a990a0c87bd4f74c1985261095ac1d55c1c
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  - allow the facter test to set nixpkgs.hostPlatform
  - ignore unsupported udev bus values from QEMU input devices
---
 nixos/tests/facter/default.nix                |  2 ++
 .../ignore-unknown-udev-bus.patch             | 22 +++++++++++++++++++
 pkgs/by-name/ni/nixos-facter/package.nix      |  5 +++++
 3 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixos-facter/ignore-unknown-udev-bus.patch

diff --git a/nixos/tests/facter/default.nix b/nixos/tests/facter/default.nix
index 7083d5d8bd09..cdddcc341cbf 100644
--- a/nixos/tests/facter/default.nix
+++ b/nixos/tests/facter/default.nix
@@ -5,6 +5,8 @@
     maintainers = [ mic92 ];
   };
 
+  node.pkgsReadOnly = false;
+
   nodes.machine = {
     hardware.facter.reportPath = ./facter.json;
     environment.systemPackages = [ pkgs.nixos-facter ];
diff --git a/pkgs/by-name/ni/nixos-facter/ignore-unknown-udev-bus.patch b/pkgs/by-name/ni/nixos-facter/ignore-unknown-udev-bus.patch
new file mode 100644
index 000000000000..9c1cd86067d4
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-facter/ignore-unknown-udev-bus.patch
@@ -0,0 +1,22 @@
+diff --git a/pkg/udev/udev.go b/pkg/udev/udev.go
+index 61f60e6..84ab30b 100644
+--- a/pkg/udev/udev.go
++++ b/pkg/udev/udev.go
+@@ -42,6 +42,7 @@ import "C"
+ import (
+ 	"errors"
+ 	"fmt"
++	"log/slog"
+ 	"os/exec"
+ 	"strconv"
+ 	"strings"
+@@ -218,7 +219,8 @@ func NewUdev(env map[string]string) (*Udev, error) {
+ 
+ 	if bus, ok := env["ID_BUS"]; ok {
+ 		if err := result.Bus.UnmarshalText([]byte(bus)); err != nil {
+-			return nil, fmt.Errorf("failed to parse bus: %w", err)
++			slog.Debug("ignoring unsupported udev bus", "bus", bus)
++			result.Bus = 0
+ 		}
+ 	}
+ 
diff --git a/pkgs/by-name/ni/nixos-facter/package.nix b/pkgs/by-name/ni/nixos-facter/package.nix
index 9a0379f2fa2a..d83f31a2ade4 100644
--- a/pkgs/by-name/ni/nixos-facter/package.nix
+++ b/pkgs/by-name/ni/nixos-facter/package.nix
@@ -34,6 +34,11 @@ buildGoModule (finalAttrs: {
     hash = "sha256-bbF16siqAqokXOHwLmBL61p/C7YiDGqBJhhJiF08pHk=";
   };
 
+  # Ignore unsupported udev bus values seen in the NixOS VM test environment.
+  patches = [
+    ./ignore-unknown-udev-bus.patch
+  ];
+
   vendorHash = "sha256-5duwAxAgbPZIbbgzZE2m574TF/0+jF/TvTKI4YBH6jM=";
 
   env.CGO_ENABLED = 1;
