From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steamcmd: Apply nixfmt
Date: Sun, 29 Mar 2026 17:47:18 +0000
Message-ID: <504765.patch.754b26fbe0ab@nixpkgs.nixlore.dev>
In-Reply-To: <504765@nixpkgs.nixlore.dev>
References: <504765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504765/commits/754b26fbe0ab07b478b92587df8dca11e7e41a99
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/st/steamcmd/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/steamcmd/package.nix b/pkgs/by-name/st/steamcmd/package.nix
index f0eb5045bf14..e3448c0b65ea 100644
--- a/pkgs/by-name/st/steamcmd/package.nix
+++ b/pkgs/by-name/st/steamcmd/package.nix
@@ -29,7 +29,8 @@ stdenvNoCC.mkDerivation {
   version = "20180104"; # According to steamcmd_linux.tar.gz mtime
 
   src =
-    srcs.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+    srcs.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
 
   # The source tarball does not have a single top-level directory.
   preUnpack = ''
@@ -49,7 +50,9 @@ stdenvNoCC.mkDerivation {
       --subst-var out \
       --subst-var-by coreutils ${coreutils} \
       --subst-var-by steamRoot '${steamRoot}' \
-      --subst-var-by steamRun ${if stdenvNoCC.hostPlatform.isLinux then (lib.getExe steam-run) else "exec"}
+      --subst-var-by steamRun ${
+        if stdenvNoCC.hostPlatform.isLinux then (lib.getExe steam-run) else "exec"
+      }
     chmod 0755 $out/bin/steamcmd
   '';
 
