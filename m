From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/akkoma: make assertion message more informative
Date: Sat, 20 Jun 2026 21:08:19 +0000
Message-ID: <533739.patch.77539dfef5b2@nixpkgs.nixlore.dev>
In-Reply-To: <533739@nixpkgs.nixlore.dev>
References: <533739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533739/commits/77539dfef5b23a6fdb202314db7080adc8ffb5fd
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/akkoma.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index fb3bad0cc504..bc343817e3ad 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -1173,7 +1173,7 @@ in
           cfg.config.":pleroma".":media_proxy".enabled
           -> cfg.config.":pleroma".":media_proxy".base_url != null;
         message = ''
-          `services.akkoma.config.":pleroma".":media_proxy".base_url` must be set when the media proxy is enabled.
+          `services.akkoma.config.":pleroma".":media_proxy".base_url` must be set to a URL with a different host component (domain name) than the web endpoint when the media proxy is enabled.
         '';
       }
     ];
