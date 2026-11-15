From: "mavolin" <github@mavolin.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshuttle: add sshpass to the wrapper's PATH
Date: Sun, 15 Nov 2026 21:21:55 +0000
Message-ID: <588756.patch.fc74938f3898@nixpkgs.nixlore.dev>
In-Reply-To: <588756@nixpkgs.nixlore.dev>
References: <588756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588756/commits/fc74938f3898e0f7ad0635a4ba9e588b50b241b5
X-GitHub-Login: mavolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When supplying a password on the commandline, sshuttle uses sshpass to initiate the SSH connection (instead of invoking ssh directly). This commit adds the missing sshpass dependency to the PATH of the wrapper, to facilitate such a scenario.
---
 pkgs/by-name/ss/sshuttle/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ss/sshuttle/package.nix b/pkgs/by-name/ss/sshuttle/package.nix
index 15fff98be47b..f122dd847ee5 100644
--- a/pkgs/by-name/ss/sshuttle/package.nix
+++ b/pkgs/by-name/ss/sshuttle/package.nix
@@ -11,6 +11,7 @@
   net-tools,
   openssh,
   procps,
+  sshpass,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -52,6 +53,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
             coreutils
             openssh
             procps
+            sshpass
           ]
           ++ lib.optionals stdenv.hostPlatform.isLinux [
             iptables
