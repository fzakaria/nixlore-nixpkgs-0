From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] nixos/ccache: swap nix-ccache from perl script to writeCBin to avoid LPE
Date: Wed, 11 Nov 2026 09:14:49 +0000
Message-ID: <586630.patch.c511d07d4c0e@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/c511d07d4c0e502659b8dd163792072ce6745e9f
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 32ed9a733d60d808805fbaf341cf7ec2ddf43d38)
---
 nixos/modules/programs/ccache.nix | 37 ++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/programs/ccache.nix b/nixos/modules/programs/ccache.nix
index 4f6b5259afb9..0651e37a2a36 100644
--- a/nixos/modules/programs/ccache.nix
+++ b/nixos/modules/programs/ccache.nix
@@ -55,20 +55,31 @@ in
         inherit (cfg) owner group;
         setuid = false;
         setgid = true;
-        source = pkgs.writeScript "nix-ccache.pl" ''
-          #!${pkgs.perl}/bin/perl
+        source = lib.getExe (
+          (pkgs.writeCBin "nix-ccache" ''
+            #include <err.h>
+            #include <regex.h>
+            #include <unistd.h>
 
-          %ENV=( CCACHE_DIR => '${cfg.cacheDir}' );
-          sub untaint {
-            my $v = shift;
-            return '-C' if $v eq '-C' || $v eq '--clear';
-            return '-V' if $v eq '-V' || $v eq '--version';
-            return '-s' if $v eq '-s' || $v eq '--show-stats';
-            return '-z' if $v eq '-z' || $v eq '--zero-stats';
-            exec('${pkgs.ccache}/bin/ccache', '-h');
-          }
-          exec('${pkgs.ccache}/bin/ccache', map { untaint $_ } @ARGV);
-        '';
+            #define CCACHE "${lib.getExe pkgs.ccache}"
+
+            int main(int argc, char *argv[]) {
+              regex_t allowed;
+              if (regcomp(&allowed, "^(-[CVsz]|--(clear|version|show-stats|zero-stats))$", REG_EXTENDED | REG_NOSUB))
+                err(1, "regcomp");
+
+              // if any arg isn't on the allowlist, run `ccache` w/o args
+              for (int i = 1; i < argc; i++)
+                if (regexec(&allowed, argv[i], 0, nullptr, 0))
+                  argv[1] = nullptr;
+
+              argv[0] = CCACHE;
+              execve(CCACHE, argv, (char *[]){ "CCACHE_DIR=${cfg.cacheDir}", nullptr });
+              err(127, CCACHE);
+            }
+          '').overrideAttrs
+            { env.NIX_CFLAGS_COMPILE = "-std=c23"; }
+        );
       };
     })
 
