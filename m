From: =?utf-8?q?Richard_Tich=C3=BD?= <richard@tichy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.tp_smapi: patch strncpy
Date: Tue, 22 Sep 2026 12:07:55 +0000
Message-ID: <565825.patch.9d917ede31ef@nixpkgs.nixlore.dev>
In-Reply-To: <565825@nixpkgs.nixlore.dev>
References: <565825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565825/commits/9d917ede31ef834b6792608bd7e12c77bb24006e
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is using the `strncpy` function that has been removed in
Linux v7.2. Because the function has been removed, the package has been
failing to build ever since.

The Hydra builds have been failing since the release of v7.2, including
`linux_latest`, `linux_7_2`, `linux_zen`, and other kernels.

Once the upstream merges the required changes, we should update the
package.

Hydra -
https://hydra.nixos.org/eval/1829382?filter=tp_smapi&compare=1829373&full=1#tabs-still-fail

nixpkgs issue - https://github.com/NixOS/nixpkgs/issues/565795

upstream issue - https://github.com/linux-thinkpad/tp_smapi/issues/82
---
 .../0001-use-strscpy-instead-of-strncpy.patch | 23 +++++++++++++++++++
 pkgs/os-specific/linux/tp_smapi/default.nix   | 11 +++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/os-specific/linux/tp_smapi/0001-use-strscpy-instead-of-strncpy.patch

diff --git a/pkgs/os-specific/linux/tp_smapi/0001-use-strscpy-instead-of-strncpy.patch b/pkgs/os-specific/linux/tp_smapi/0001-use-strscpy-instead-of-strncpy.patch
new file mode 100644
index 000000000000..0b37fb5031cd
--- /dev/null
+++ b/pkgs/os-specific/linux/tp_smapi/0001-use-strscpy-instead-of-strncpy.patch
@@ -0,0 +1,23 @@
+From 0483993a64f6d922d71dddd8f7f353d8bc22d1bf Mon Sep 17 00:00:00 2001
+From: Evgeni Golov <evgeni@golov.de>
+Date: Sat, 29 Aug 2026 19:30:32 +0200
+Subject: [PATCH] use strscpy instead of strncpy
+
+strncpy was removed in Linux 7.2
+---
+ tp_smapi.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/tp_smapi.c b/tp_smapi.c
+index 39ac601..cb01212 100644
+--- a/tp_smapi.c
++++ b/tp_smapi.c
+@@ -669,7 +669,7 @@ static ssize_t show_tp_ec_bat_str(u8 arg0, int offset, int maxlen,
+ 	ret = read_tp_ec_row(arg0, bat, 0, row);
+ 	if (ret)
+ 		return ret;
+-	strncpy(buf, (char *)row+offset, maxlen);
++	strscpy(buf, (char *)row+offset, maxlen);
+ 	buf[maxlen] = 0;
+ 	strcat(buf, "\n");
+ 	return strlen(buf);
diff --git a/pkgs/os-specific/linux/tp_smapi/default.nix b/pkgs/os-specific/linux/tp_smapi/default.nix
index 799c252a684f..c89c8a02a619 100644
--- a/pkgs/os-specific/linux/tp_smapi/default.nix
+++ b/pkgs/os-specific/linux/tp_smapi/default.nix
@@ -17,6 +17,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-rB+DNgWUXd1oQBbDgVEAJVJ16nKCaKDtWGAmpcFsx+A=";
   };
 
+  patches = [
+    # Linux v7.2 removed function strncpy, have to use strscpy instead.
+    # This is an open issue in upstream, patching with upstream PR's commit.
+    # This patch should be removed once the PR is merged in upstream.
+    #
+    # Upstream issue: https://github.com/linux-thinkpad/tp_smapi/issues/82
+    # Upstream pull request: https://github.com/linux-thinkpad/tp_smapi/pull/81
+    # Upstream commit: https://github.com/linux-thinkpad/tp_smapi/commit/0483993a64f6d922d71dddd8f7f353d8bc22d1bf
+    ./0001-use-strscpy-instead-of-strncpy.patch
+  ];
+
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   hardeningDisable = [ "pic" ];
