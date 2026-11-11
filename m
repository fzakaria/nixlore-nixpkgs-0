From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linyaps: drop tmpfiles rule that expands to a read-only store path
Date: Wed, 11 Nov 2026 16:20:38 +0000
Message-ID: <586795.patch.e2a0706f2bf9@nixpkgs.nixlore.dev>
In-Reply-To: <586795@nixpkgs.nixlore.dev>
References: <586795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586795/commits/e2a0706f2bf9d4624a73ad81ad7720d551950da7
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode coding agent (ZhipuAI GLM-5.3)
---
 .../li/linyaps/drop-tmpfiles-hook-dir.patch       | 15 +++++++++++++++
 pkgs/by-name/li/linyaps/package.nix               |  1 +
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/li/linyaps/drop-tmpfiles-hook-dir.patch

diff --git a/pkgs/by-name/li/linyaps/drop-tmpfiles-hook-dir.patch b/pkgs/by-name/li/linyaps/drop-tmpfiles-hook-dir.patch
new file mode 100644
index 000000000000..4402654ec283
--- /dev/null
+++ b/pkgs/by-name/li/linyaps/drop-tmpfiles-hook-dir.patch
@@ -0,0 +1,15 @@
+# Drop the tmpfiles rule that expands to a path under
+# CMAKE_INSTALL_FULL_SYSCONFDIR, which is read-only with the nixpkgs packaging.
+# Not sent upstream: the rule is the only creator of the hooks directory on FHS
+# distros and is correct there; upstream has stated they have no NixOS support
+# plans (https://github.com/OpenAtom-Linyaps/linyaps/issues/1070).
+diff --git a/misc/lib/tmpfiles.d/linglong.conf b/misc/lib/tmpfiles.d/linglong.conf
+index 7fcfcce..d6c0b15 100644
+--- a/misc/lib/tmpfiles.d/linglong.conf
++++ b/misc/lib/tmpfiles.d/linglong.conf
+@@ -13,5 +13,3 @@ d /run/linglong 1777 @LINGLONG_USERNAME@ @LINGLONG_USERNAME@ - -
+ 
+ f /run/linglong/lock 0644 @LINGLONG_USERNAME@ @LINGLONG_USERNAME@ - -
+ 
+-# Create a directory to place the hook script
+-d @CMAKE_INSTALL_FULL_SYSCONFDIR@/linglong/config.d 0755 root root - -
diff --git a/pkgs/by-name/li/linyaps/package.nix b/pkgs/by-name/li/linyaps/package.nix
index 532ca970d9bd..4e6a62fc3479 100644
--- a/pkgs/by-name/li/linyaps/package.nix
+++ b/pkgs/by-name/li/linyaps/package.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./fix-host-path.patch
+    ./drop-tmpfiles-hook-dir.patch
   ];
 
   postPatch = ''
