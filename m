From: "Siren" <avosirenfal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/fontconfig: concatStringsSep -> concatMapStrings
Date: Tue, 26 May 2026 23:24:24 +0000
Message-ID: <524628.patch.134e32b7c711@nixpkgs.nixlore.dev>
In-Reply-To: <524628@nixpkgs.nixlore.dev>
References: <524628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524628/commits/134e32b7c7111ad9210db13c794beaf010723d82
X-GitHub-Login: avosirenfal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: gabby <GenuineGabriella@gmail.com>
---
 nixos/modules/config/fonts/fontconfig.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 74a931e8b0c5..861b17cc96a2 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -135,7 +135,7 @@ let
         key: fonts:
         lib.optionalString ((builtins.length fonts) > 0) ''
           <${key}>
-          ${lib.concatStringsSep "" (map (font: "<family>${font}</family>") fonts)}
+          ${lib.concatMapStrings (font: "<family>${font}</family>") fonts}
           </${key}>
         '';
 
