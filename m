From: "stevelr" <stevelr.git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-container: use chattr from e2fsprogs
Date: Fri, 16 Oct 2026 02:59:24 +0000
Message-ID: <574683.patch.de4da7565c1d@nixpkgs.nixlore.dev>
In-Reply-To: <574683@nixpkgs.nixlore.dev>
References: <574683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574683/commits/de4da7565c1de3281a6251fe9799a68c32fde99b
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-container destroy` runs `chattr -i` on the container's immutable
/var/empty before removing the container directory, but looked up chattr
in PATH and ignored failures. On systems without e2fsprogs (e.g. systems
without ext filesystems that use systemd in stage 1), the immutable flag
was not removed and destroy left the container directory behind:

  rm: cannot remove '/var/lib/nixos-containers/demo/var/empty': Operation not permitted

Refer to chattr by store path, like nsenter and su.

Reported in https://github.com/extra-container/extra-container/issues/4

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: stevelr <stevelr.git@pm.me>
---
 pkgs/by-name/ni/nixos-container/nixos-container.pl | 3 ++-
 pkgs/by-name/ni/nixos-container/package.nix        | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-container/nixos-container.pl b/pkgs/by-name/ni/nixos-container/nixos-container.pl
index c23a90e4f870..1ff84afe5b35 100755
--- a/pkgs/by-name/ni/nixos-container/nixos-container.pl
+++ b/pkgs/by-name/ni/nixos-container/nixos-container.pl
@@ -16,6 +16,7 @@ my $nixpkgsLib = "@lib@";
 
 my $nsenter = "@util-linux@/bin/nsenter";
 my $su = "@su@";
+my $chattr = "@chattr@";
 
 my $configurationDirectory = "@configurationDirectory@";
 my $stateDirectory = "@stateDirectory@";
@@ -208,7 +209,7 @@ sub clearContainerState {
 
     safeRemoveTree($profileDir) if -e $profileDir;
     safeRemoveTree($gcRootsDir) if -e $gcRootsDir;
-    system("chattr", "-i", "$root/var/empty") if -e "$root/var/empty";
+    system($chattr, "-i", "$root/var/empty") if -e "$root/var/empty";
     safeRemoveTree($root) if -e $root;
     unlink($configFile) or die;
 }
diff --git a/pkgs/by-name/ni/nixos-container/package.nix b/pkgs/by-name/ni/nixos-container/package.nix
index 5f90f91bf7bc..5a81b63548bf 100644
--- a/pkgs/by-name/ni/nixos-container/package.nix
+++ b/pkgs/by-name/ni/nixos-container/package.nix
@@ -4,6 +4,7 @@
   perl,
   shadow,
   util-linux,
+  e2fsprogs,
   installShellFiles,
   configurationDirectory ? "/etc/nixos-containers",
   stateDirectory ? "/var/lib/nixos-containers",
@@ -22,6 +23,7 @@ replaceVarsWith {
       p.IPCRun
     ]);
     su = "${shadow.su}/bin/su";
+    chattr = "${lib.getBin e2fsprogs}/bin/chattr";
     lib = "${path + "/lib"}";
 
     inherit configurationDirectory stateDirectory util-linux;
