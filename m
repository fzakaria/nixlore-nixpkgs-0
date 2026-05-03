From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tinyauth: add enableUnixSocket option
Date: Sun, 03 May 2026 15:02:09 +0000
Message-ID: <516128.patch.cdeb027c6969@nixpkgs.nixlore.dev>
In-Reply-To: <516128@nixpkgs.nixlore.dev>
References: <516128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516128/commits/cdeb027c6969cab5ba58292a45d57db3c27989ab
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To let other processes access this UNIX socket, umask 0007 is required.
This way the socket will have permission 770 (u=rwx,g=rwx,o=).

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 nixos/modules/services/security/tinyauth.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/tinyauth.nix b/nixos/modules/services/security/tinyauth.nix
index 3cceabecfb64..17b9826da813 100644
--- a/nixos/modules/services/security/tinyauth.nix
+++ b/nixos/modules/services/security/tinyauth.nix
@@ -149,6 +149,11 @@ in
       default = "tinyauth";
       description = "Group account under which Tinyauth runs.";
     };
+
+    enableUnixSocket = mkEnableOption (
+      "a UNIX domain socket at `/run/tinyauth/tinyauth.sock`"
+      + " instead of listening on an IP address and port."
+    );
   };
 
   config = mkIf cfg.enable {
@@ -174,6 +179,7 @@ in
         GIN_MODE = "release";
         TINYAUTH_DATABASE_PATH = "${cfg.dataDir}/tinyauth.db";
         TINYAUTH_RESOURCES_PATH = "${cfg.dataDir}/resources";
+        TINYAUTH_SERVER_SOCKETPATH = mkIf cfg.enableUnixSocket "%t/tinyauth/tinyauth.sock";
       };
 
       serviceConfig = {
@@ -181,6 +187,8 @@ in
         User = cfg.user;
         Group = cfg.group;
         WorkingDirectory = cfg.dataDir;
+        RuntimeDirectory = mkIf cfg.enableUnixSocket "tinyauth";
+        RuntimeDirectoryMode = mkIf cfg.enableUnixSocket "750";
         ExecStart = getExe cfg.package;
         Restart = "always";
 
@@ -224,7 +232,7 @@ in
           "~@privileged"
           "~@resources"
         ];
-        UMask = "0077";
+        UMask = if cfg.enableUnixSocket then "0007" else "0077";
       };
     };
 
