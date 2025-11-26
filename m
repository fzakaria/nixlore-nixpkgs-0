From: "Joschua Kesper" <jokesper@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpa_supplicant: allow multiple specifications of extraConfig
Date: Wed, 26 Nov 2025 01:42:24 +0000
Message-ID: <465121.patch.6c8e858977dd@nixpkgs.nixlore.dev>
In-Reply-To: <465121@nixpkgs.nixlore.dev>
References: <465121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465121/commits/6c8e858977dd560fce59af60158b0bf0ce6a03e2
X-GitHub-Login: jokesper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wpa_supplicant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 536aebe4931c..4eb16cc7b2b3 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -507,7 +507,7 @@ in
       };
 
       extraConfig = mkOption {
-        type = types.str;
+        type = types.lines;
         default = "";
         example = ''
           p2p_disabled=1
