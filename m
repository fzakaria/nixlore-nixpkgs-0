From: "Nova Hahn" <mail@novahahn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brscan4: Wrap brsaneconfig4 correctly in preload
Date: Thu, 28 Aug 2025 12:35:51 +0000
Message-ID: <437901.patch.ac7282c3f043@nixpkgs.nixlore.dev>
In-Reply-To: <437901@nixpkgs.nixlore.dev>
References: <437901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437901/commits/ac7282c3f043347e4da5c88c5e33b2eac0ebffc8
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes to preload.c:
- wrap execve
- update path brsaneconfig4 expects its helper executables
---
 pkgs/by-name/br/brscan4/package.nix |  2 +-
 pkgs/by-name/br/brscan4/preload.c   | 12 ++++++------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/br/brscan4/package.nix b/pkgs/by-name/br/brscan4/package.nix
index 009232d7b969..13410f5de668 100644
--- a/pkgs/by-name/br/brscan4/package.nix
+++ b/pkgs/by-name/br/brscan4/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     done
     popd > /dev/null
 
-    # Generate an LD_PRELOAD wrapper to redirect execvp(), open() and open64()
+    # Generate an LD_PRELOAD wrapper to redirect various system
     # calls to `/opt/brother/scanner/brscan4`.
     preload=$out/libexec/brother/scanner/brscan4/libpreload.so
     mkdir -p $(dirname $preload)
diff --git a/pkgs/by-name/br/brscan4/preload.c b/pkgs/by-name/br/brscan4/preload.c
index 016162770934..4c97367676ad 100644
--- a/pkgs/by-name/br/brscan4/preload.c
+++ b/pkgs/by-name/br/brscan4/preload.c
@@ -1,5 +1,5 @@
-/* Brgen4 search for configuration under `/etc/opt/brother/scanner/brscan4`. This
-   LD_PRELOAD library intercepts execvp(), open and open64 calls to redirect them to
+/* Brgen4 search for configuration under `/opt/brother/scanner/brscan4`. This
+   LD_PRELOAD library intercepts various calls to redirect them to
    the corresponding location in $out. Also support specifying an alternate
    file name for `brsanenetdevice4.cfg` which otherwise is invariable
    created at `/etc/opt/brother/scanner/brscan4`*/
@@ -16,7 +16,7 @@
 #include <string.h>
 #include <dirent.h>
 
-char origDir [] = "/etc/opt/brother/scanner/brscan4";
+char origDir [] = "/opt/brother/scanner/brscan4";
 char realDir [] = OUT "/opt/brother/scanner/brscan4";
 
 char devCfgFileNameEnvVar [] = "BRSANENETDEVICE4_CFG_FILENAME";
@@ -98,11 +98,11 @@ const char* rewriteSystemCall(const char* command, char* buf, unsigned maxBuf)
     return result;
 }
 
-int execvp(const char * path, char * const argv[])
+int execve(const char *path, char *const argv[], char *const envp[])
 {
-    int (*_execvp) (const char *, char * const argv[]) = dlsym(RTLD_NEXT, "execvp");
+    int (*_execve) (const char *, char *const argv[], char *const envp[]) = dlsym(RTLD_NEXT, "execve");
     char buf[PATH_MAX];
-    return _execvp(rewrite(path, buf), argv);
+    return _execve(rewrite(path, buf), argv, envp);
 }
 
 
