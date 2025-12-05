From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos/ydotool: use sessionVariables for graphic settings
Date: Fri, 05 Dec 2025 19:56:25 +0000
Message-ID: <468214.patch.15dea89fb435@nixpkgs.nixlore.dev>
In-Reply-To: <468214@nixpkgs.nixlore.dev>
References: <468214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468214/commits/15dea89fb43501d433758ac74db99e3d48a1fd46
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ydotool.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/ydotool.nix b/nixos/modules/programs/ydotool.nix
index 61322cf3fce5..116789480969 100644
--- a/nixos/modules/programs/ydotool.nix
+++ b/nixos/modules/programs/ydotool.nix
@@ -41,7 +41,7 @@ in
           Group = config.programs.ydotool.group;
           RuntimeDirectory = runtimeDirectory;
           RuntimeDirectoryMode = "0750";
-          ExecStart = "${lib.getExe' pkgs.ydotool "ydotoold"} --socket-path=${config.environment.variables.YDOTOOL_SOCKET} --socket-perm=0660";
+          ExecStart = "${lib.getExe' pkgs.ydotool "ydotoold"} --socket-path=${config.environment.sessionVariables.YDOTOOL_SOCKET} --socket-perm=0660";
 
           # hardening
 
@@ -85,7 +85,7 @@ in
         };
       };
 
-      environment.variables = {
+      environment.sessionVariables = {
         YDOTOOL_SOCKET = "/run/${runtimeDirectory}/socket";
       };
       environment.systemPackages = with pkgs; [ ydotool ];
