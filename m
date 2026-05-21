From: "Proteus Qian" <sudaku233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/bind: add defaultText to checkConfig and remove stale comment
Date: Thu, 21 May 2026 18:05:38 +0000
Message-ID: <522745.patch.dc874505dade@nixpkgs.nixlore.dev>
In-Reply-To: <522745@nixpkgs.nixlore.dev>
References: <522745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522745/commits/dc874505dadeef9e555585b67c2342d49e6b4141
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add defaultText to checkConfig so the NixOS manual can render the computed default expression without evaluating it at doc-generation time
- remove stale "Kept exactly as your original logic" note from the BEGIN Functions comment

Signed-off-by: Proteus Qian <sudaku233@outlook.com>
Assisted-by: Gemini 3.1 Pro Preview
---
 nixos/modules/services/networking/bind.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 4531749b8e1f..e38e6630ea5c 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -160,7 +160,7 @@ let
     '';
   };
 
-  ## BEGIN Functions (Kept exactly as your original logic)
+  ## BEGIN Functions
   # Usage example
   # gen_v4_records {Proteus-Desktop = [{ipv4 = "100.89.227.22";} {ipv4 = "10.0.0.3";}]; Proteus-NUC = [{ipv4 = "100.64.161.20"; } {ipv4 = "10.0.0.2";}];}
   # => ''
@@ -644,6 +644,9 @@ in
       checkConfig = lib.mkOption {
         type = lib.types.bool;
         default = lib.any (domain: !domain.mutable) (builtins.attrValues cfg.domains);
+        defaultText = lib.literalExpression ''
+          lib.any (domain: !domain.mutable) (builtins.attrValues config.services.bind.domains)
+        '';
         description = ''
           Check configuration.
 
