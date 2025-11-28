From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nfs-utils: add passthru.updateScript
Date: Fri, 28 Nov 2025 18:00:51 +0000
Message-ID: <466008.patch.c90bc2a94bd6@nixpkgs.nixlore.dev>
In-Reply-To: <466008@nixpkgs.nixlore.dev>
References: <466008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466008/commits/c90bc2a94bd6f4418b57491f6e6002df4d548107
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfs-utils/package.nix |  2 ++
 pkgs/by-name/nf/nfs-utils/update.sh   | 10 ++++++++++
 2 files changed, 12 insertions(+)
 create mode 100755 pkgs/by-name/nf/nfs-utils/update.sh

diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index 0ba6d560dc5b..4b8e09fa1a16 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -181,6 +181,8 @@ stdenv.mkDerivation rec {
     nfs4-kerberos = nixosTests.nfs4.kerberos;
   };
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     description = "Linux user-space NFS utilities";
 
diff --git a/pkgs/by-name/nf/nfs-utils/update.sh b/pkgs/by-name/nf/nfs-utils/update.sh
new file mode 100755
index 000000000000..5174881c873b
--- /dev/null
+++ b/pkgs/by-name/nf/nfs-utils/update.sh
@@ -0,0 +1,10 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils gnugrep common-updater-scripts nix-update
+
+# tags look like nfs-utils-2-8-4
+version=$(list-git-tags --url=git://git.linux-nfs.org/projects/steved/nfs-utils.git | grep -oP '^nfs-utils-\d+-\d+-\d+$' | sort -rV | head -1)
+# remove nfs-utils- prefix
+version="${version#nfs-utils-}"
+# replace - with .
+version="${version//-/.}"
+nix-update --version="$version" nfs-utils
