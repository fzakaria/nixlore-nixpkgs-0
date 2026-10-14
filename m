From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/56] nixos/fluxer: service ordering: app-proxy after fluxer-api
Date: Wed, 14 Oct 2026 17:11:15 +0000
Message-ID: <574069.patch.54f8b8f389cd@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/54f8b8f389cdc8f6eadc201d59e4d008035b6989
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/fluxer/app-proxy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/fluxer/app-proxy.nix b/nixos/modules/services/web-apps/fluxer/app-proxy.nix
index e98285e8a363..a8e6c701eaf3 100644
--- a/nixos/modules/services/web-apps/fluxer/app-proxy.nix
+++ b/nixos/modules/services/web-apps/fluxer/app-proxy.nix
@@ -26,7 +26,7 @@ in
           wantedBy = [ "fluxer.target" ];
           partOf = [ "fluxer.target" ];
           after = [
-            "api.service"
+            "fluxer-api.service"
             "nginx.service"
             "caddy.service"
           ];
