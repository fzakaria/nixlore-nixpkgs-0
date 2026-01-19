From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] nixos/keepalived: replace bash wrapper in `ExecStartPre`
Date: Mon, 19 Jan 2026 14:25:22 +0000
Message-ID: <481640.patch.a2d50c8c918c@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640/commits/a2d50c8c918c3ccdcc6a7e502f922d44ce9c379e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/keepalived/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
index 6c4a44ca6c72..4a2078b10660 100644
--- a/nixos/modules/services/networking/keepalived/default.nix
+++ b/nixos/modules/services/networking/keepalived/default.nix
@@ -379,13 +379,11 @@ in
           PIDFile = pidFile;
           KillMode = "process";
           RuntimeDirectory = "keepalived";
+          RuntimeDirectoryMode = "0700";
           EnvironmentFile = lib.optional (cfg.secretFile != null) cfg.secretFile;
-          ExecStartPre = lib.optional (cfg.secretFile != null) (
-            pkgs.writeShellScript "keepalived-pre-start" ''
-              umask 077
-              ${pkgs.envsubst}/bin/envsubst -i "${keepalivedConf}" > ${finalConfigFile}
-            ''
-          );
+          ExecStartPre = lib.optional (
+            cfg.secretFile != null
+          ) "${pkgs.envsubst}/bin/envsubst -i '${keepalivedConf}' -o '${finalConfigFile}'";
           ExecStart =
             "${lib.getExe cfg.package}"
             + " -f ${finalConfigFile}"
