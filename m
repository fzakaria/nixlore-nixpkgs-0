From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openssh: split out dev and man outputs
Date: Sat, 11 Oct 2025 01:47:29 +0000
Message-ID: <450868.patch.061b844928aa@nixpkgs.nixlore.dev>
In-Reply-To: <450868@nixpkgs.nixlore.dev>
References: <450868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450868/commits/061b844928aaf29682025ee6653e6a2f1e82a89c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splitting `dev` allows to reduce the closure size for static build from
150MB to 75MB.
---
 pkgs/tools/networking/openssh/common.nix | 8 +++++++-
 pkgs/tools/networking/openssh/copyid.nix | 6 +++++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 253f1aaaccc5..e06d2201a680 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -51,6 +51,12 @@ assert withFIDO -> withSecurityKey;
 stdenv.mkDerivation (finalAttrs: {
   inherit pname version src;
 
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
   patches = [
     # Making openssh pass the LOCALE_ARCHIVE variable to the forked session processes,
     # so the session 'bash' will receive the proper locale archive, and thus process
@@ -221,7 +227,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Install ssh-copy-id, it's very useful.
     cp contrib/ssh-copy-id $out/bin/
     chmod +x $out/bin/ssh-copy-id
-    cp contrib/ssh-copy-id.1 $out/share/man/man1/
+    cp contrib/ssh-copy-id.1 $man/share/man/man1/
   '';
 
   installTargets = [ "install-nokeys" ];
diff --git a/pkgs/tools/networking/openssh/copyid.nix b/pkgs/tools/networking/openssh/copyid.nix
index 55da4a5c701c..e8d6f4b3f388 100644
--- a/pkgs/tools/networking/openssh/copyid.nix
+++ b/pkgs/tools/networking/openssh/copyid.nix
@@ -6,6 +6,10 @@
 
 runCommand "ssh-copy-id-${openssh.version}"
   {
+    outputs = [
+      "out"
+      "man"
+    ];
     meta = openssh.meta // {
       description = "Tool to copy SSH public keys to a remote machine";
       priority = (openssh.meta.priority or lib.meta.defaultPriority) - 1;
@@ -13,5 +17,5 @@ runCommand "ssh-copy-id-${openssh.version}"
   }
   ''
     install -Dm 755 {${openssh},$out}/bin/ssh-copy-id
-    install -Dm 644 {${openssh},$out}/share/man/man1/ssh-copy-id.1.gz
+    install -Dm 644 {${openssh.man},$man}/share/man/man1/ssh-copy-id.1.gz
   ''
