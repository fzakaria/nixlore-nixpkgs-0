From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] darwin.adv_cmds: fix build after 26.4 source release update
Date: Sun, 24 May 2026 18:36:11 +0000
Message-ID: <523715.patch.a11c6800090f@nixpkgs.nixlore.dev>
In-Reply-To: <523715@nixpkgs.nixlore.dev>
References: <523715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523715/commits/a11c6800090f2c29c52ef4dc849f18c34f731e94
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5663b16973445e8f1c58057f55599b3c9882cbc7)
---
 pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix b/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
index 3ded625c156b..3f0e13b38f2a 100644
--- a/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
@@ -14,7 +14,7 @@
 let
   Libc = sourceRelease "Libc";
   libplatform = sourceRelease "libplatform";
-  xnu = sourceRelease "xnu";
+  xnu = sourceRelease "xnu"; # Can’t use xnuHeaders because adv_cmds is a transitive dependency of xnuHeaders.
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "adv_cmds-deps-private-headers";
@@ -27,6 +27,9 @@ let
       install -D -m644 -t "$out/include/System/sys" \
         '${xnu}/bsd/sys/persona.h' \
         '${xnu}/bsd/sys/proc.h'
+
+      install -D -m644 -t "$out/include/sys" \
+        '${xnu}/bsd/sys/proc_private.h'
     '';
   };
 in
