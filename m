From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/31] freebsd.arp: init
Date: Sun, 07 Dec 2025 05:39:01 +0000
Message-ID: <468621.patch.e439ac2d0dce@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/e439ac2d0dceb5c71ac857c4d1b8643c744a1112
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/arp.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/arp.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/arp.nix b/pkgs/os-specific/bsd/freebsd/pkgs/arp.nix
new file mode 100644
index 000000000000..467ef8d7080e
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/arp.nix
@@ -0,0 +1,12 @@
+{
+  lib,
+  mkDerivation,
+  libxo,
+}:
+mkDerivation {
+  path = "usr.sbin/arp";
+  buildInputs = [ libxo ];
+
+  meta.platforms = lib.platforms.freebsd;
+  meta.mainProgram = "arp";
+}
