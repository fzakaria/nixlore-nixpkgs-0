From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/murmur: Encapsulate process in a dedicated root
Date: Sat, 22 Aug 2026 00:06:37 +0000
Message-ID: <555242.patch.b196c05e51a3@nixpkgs.nixlore.dev>
In-Reply-To: <555242@nixpkgs.nixlore.dev>
References: <555242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555242/commits/b196c05e51a386270cad9d29b015126e9d1fc856
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/networking/murmur.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index b48b4c1b6095..cb85b5e853f0 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -366,13 +366,28 @@ in
         Restart = "always";
         LogsDirectory = lib.mkIf cfg.logToFile "murmur";
         LogsDirectoryMode = "0750";
-        RuntimeDirectory = "murmur";
+        RuntimeDirectory = [
+          "murmur"
+          "murmur/rootdir"
+          "murmur/files"
+        ];
         RuntimeDirectoryMode = "0700";
         User = cfg.user;
         Group = cfg.group;
 
         # service hardening
         AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+        BindPaths = [
+          cfg.stateDir
+          "/run/murmur/files:/run/murmur"
+        ]
+        ++ lib.optional cfg.logToFile "/var/log/murmur";
+        BindReadOnlyPaths = [
+          builtins.storeDir
+          "${config.security.pki.caBundle}:/etc/ssl/certs/ca-certificates.crt"
+          "/etc/resolv.conf"
+        ]
+        ++ lib.optional (cfg.tls.useACMEHost != null) "${acmeHostDir}";
         CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
         LockPersonality = true;
         MemoryDenyWriteExecute = true;
@@ -403,6 +418,7 @@ in
         RestrictNamespaces = true;
         RestrictSUIDSGID = true;
         RestrictRealtime = true;
+        RootDirectory = "/run/murmur/rootdir";
         SocketBindAllow = [
           "${toString cfg.port}"
         ];
