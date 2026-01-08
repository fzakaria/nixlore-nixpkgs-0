From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/apiserver: replace usage of lib.types.types by lib.types
Date: Thu, 08 Jan 2026 16:12:42 +0000
Message-ID: <478117.patch.1118754b6f33@nixpkgs.nixlore.dev>
In-Reply-To: <478117@nixpkgs.nixlore.dev>
References: <478117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478117/commits/1118754b6f338f641c4338f344bde3636cd527d7
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/cluster/kubernetes/apiserver.nix  | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/apiserver.nix b/nixos/modules/services/cluster/kubernetes/apiserver.nix
index 3ab4dbeafdf5..55d0ab9b0044 100644
--- a/nixos/modules/services/cluster/kubernetes/apiserver.nix
+++ b/nixos/modules/services/cluster/kubernetes/apiserver.nix
@@ -49,7 +49,7 @@ in
   ];
 
   ###### interface
-  options.services.kubernetes.apiserver = with lib.types; {
+  options.services.kubernetes.apiserver = let inherit (lib.types) nullOr str bool listOf enum attrs path separatedString attrsOf int; in {
 
     advertiseAddress = lib.mkOption {
       description = ''
@@ -164,26 +164,26 @@ in
       servers = lib.mkOption {
         description = "List of etcd servers.";
         default = [ "http://127.0.0.1:2379" ];
-        type = types.listOf types.str;
+        type = listOf str;
       };
 
       keyFile = lib.mkOption {
         description = "Etcd key file.";
         default = null;
-        type = types.nullOr types.path;
+        type = nullOr path;
       };
 
       certFile = lib.mkOption {
         description = "Etcd cert file.";
         default = null;
-        type = types.nullOr types.path;
+        type = nullOr path;
       };
 
       caFile = lib.mkOption {
         description = "Etcd ca file.";
         default = top.caFile;
         defaultText = lib.literalExpression "config.${otop.caFile}";
-        type = types.nullOr types.path;
+        type = nullOr path;
       };
     };
 
