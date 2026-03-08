From: "Antoine 'toinux' Lesieur" <antoine.lesieur@s3ns.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.mount_cd9660: init at v0
Date: Sun, 08 Mar 2026 21:29:49 +0000
Message-ID: <498037.patch.f56c672df2b3@nixpkgs.nixlore.dev>
In-Reply-To: <498037@nixpkgs.nixlore.dev>
References: <498037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498037/commits/f56c672df2b35d603dd90dea7c34c3944a2691d0
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/mount_cd9660.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/mount_cd9660.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mount_cd9660.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mount_cd9660.nix
new file mode 100644
index 000000000000..c08ad3430247
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mount_cd9660.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  mkDerivation,
+  libkiconv,
+}:
+mkDerivation {
+  path = "sbin/mount_cd9660";
+  extraPaths = [ "sbin/mount" ];
+  buildInputs = [ libkiconv ];
+
+  meta.platforms = lib.platforms.freebsd;
+}
+
