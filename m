From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/redmine: RootDirectory
Date: Sat, 22 Aug 2026 00:27:34 +0000
Message-ID: <555256.patch.f51c234a8664@nixpkgs.nixlore.dev>
In-Reply-To: <555256@nixpkgs.nixlore.dev>
References: <555256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555256/commits/f51c234a866426bfdfaffb63d32cbe51c9cc4408
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/redmine.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 6f3dc1f3fa25..f74a6f9c11ae 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -461,9 +461,22 @@ in
         TimeoutSec = "300";
         WorkingDirectory = "${cfg.package}/share/redmine";
         ExecStart = "${bundle} exec rails server -u webrick -e production -b ${toString cfg.address} -p ${toString cfg.port}";
-        RuntimeDirectory = "redmine";
+        RuntimeDirectory = [
+          "redmine"
+          "redmine/rootdir"
+          "redmine/files"
+        ];
         RuntimeDirectoryMode = "0700";
         AmbientCapabilities = "";
+        BindPaths = [
+          cfg.stateDir
+          "/run/redmine/files:/run/redmine"
+        ];
+        BindReadOnlyPaths = [
+          builtins.storeDir
+          "${config.security.pki.caBundle}:/etc/ssl/certs/ca-certificates.crt"
+          "/etc/resolv.conf"
+        ];
         CapabilityBoundingSet = "";
         LockPersonality = true;
         MemoryDenyWriteExecute = true;
@@ -496,6 +509,7 @@ in
         RestrictNamespaces = true;
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
+        RootDirectory = "/run/redmine/rootdir";
         SocketBindAllow = [
           "tcp:${toString cfg.port}"
         ];
