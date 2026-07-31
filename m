From: "bivsk" <bivsk@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/command-not-found: provide proper context to `dbPath`
Date: Fri, 31 Jul 2026 04:02:44 +0000
Message-ID: <547630.patch.eb98ed58e417@nixpkgs.nixlore.dev>
In-Reply-To: <547630@nixpkgs.nixlore.dev>
References: <547630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547630/commits/eb98ed58e417749ff28f9a108a305084ccf0ad37
X-GitHub-Login: bivsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../programs/command-not-found/command-not-found.nix        | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
index 120feacc61b9..47c7cda680d8 100644
--- a/nixos/modules/programs/command-not-found/command-not-found.nix
+++ b/nixos/modules/programs/command-not-found/command-not-found.nix
@@ -49,10 +49,8 @@ in
 
     dbPath = lib.mkOption {
       type = lib.types.path;
-      default = pkgs.path + "/programs.sqlite";
-      defaultText = lib.literalExpression ''
-        pkgs.path + "/programs.sqlite"
-      '';
+      default = "${pkgs.path}/programs.sqlite";
+      defaultText = lib.literalExpression "\${pkgs.path}/programs.sqlite";
       description = ''
         Absolute path to `programs.sqlite`, which contains mappings from binary names to package names.
 
