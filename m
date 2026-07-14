From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/xandikos: use getExe
Date: Tue, 14 Jul 2026 22:03:25 +0000
Message-ID: <541968.patch.fb7068ad59df@nixpkgs.nixlore.dev>
In-Reply-To: <541968@nixpkgs.nixlore.dev>
References: <541968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541968/commits/fb7068ad59dfc286424b9e38113eb3f91d8e8314
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xandikos.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/xandikos.nix b/nixos/modules/services/networking/xandikos.nix
index ad2b5a5f082b..b2a425a81cd0 100644
--- a/nixos/modules/services/networking/xandikos.nix
+++ b/nixos/modules/services/networking/xandikos.nix
@@ -10,6 +10,7 @@ let
   cfg = config.services.xandikos;
 
   inherit (lib)
+    getExe
     mkDefault
     mkEnableOption
     mkIf
@@ -173,7 +174,7 @@ in
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
         ExecStart = ''
-          ${cfg.package}/bin/xandikos ${
+          ${getExe cfg.package} ${
             toCommandLineShell (optionName: {
               option = if (builtins.stringLength optionName) > 1 then "--${optionName}" else "-${optionName}";
               sep = null;
