From: "Vivek" <vivek@master-hax.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] use nativeBuildInputs
Date: Tue, 25 Nov 2025 04:41:41 +0000
Message-ID: <464800.patch.0f01e16fe035@nixpkgs.nixlore.dev>
In-Reply-To: <464800@nixpkgs.nixlore.dev>
References: <464800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464800/commits/0f01e16fe035b9226b5855e7a58dca7758534b0c
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 nixos/modules/config/nix-channel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index 1bad20988327..2fcdafbdcd8e 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -23,7 +23,7 @@ let
     text = builtins.concatStringsSep "\n" config.system.defaultChannels;
   };
 
-  channelsFileBase64 = pkgs.runCommand "base64-encode-file" { buildInputs = [ pkgs.basez ]; } ''
+  channelsFileBase64 = pkgs.runCommand "base64-encode-file" { nativeBuildInputs = [ pkgs.basez ]; } ''
     base64 --input="${channelsFilePlaintext}" --output="$out"
   '';
 
