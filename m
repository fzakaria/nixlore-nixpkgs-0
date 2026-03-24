From: "toinux" <26522723+itzwam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.mount_cd9660: init at v0
Date: Tue, 24 Mar 2026 19:04:54 +0000
Message-ID: <503121.patch.a91c2eb68680@nixpkgs.nixlore.dev>
In-Reply-To: <503121@nixpkgs.nixlore.dev>
References: <503121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503121/commits/a91c2eb68680fb546352ecb7684b42bf77389ea2
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/mount_cd9660.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/mount_cd9660.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mount_cd9660.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mount_cd9660.nix
new file mode 100644
index 000000000000..bb5e45c35724
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mount_cd9660.nix
@@ -0,0 +1,12 @@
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
\ No newline at end of file
