From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/56] nixos/fluxer: add missing port types to port options
Date: Wed, 14 Oct 2026 17:11:16 +0000
Message-ID: <574069.patch.56757a4ce94d@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/56757a4ce94d4654dc130878d9f179dc9df43a35
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/fluxer/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
index 9c28c27f9527..f2ccfbb0d486 100644
--- a/nixos/modules/services/web-apps/fluxer/default.nix
+++ b/nixos/modules/services/web-apps/fluxer/default.nix
@@ -292,6 +292,7 @@ in
             };
             base_domain = mkOption {
               internal = true;
+              readOnly = true;
               default = subconfig.domain;
             };
             public_scheme = mkOption {
@@ -380,6 +381,7 @@ in
               };
               port = mkOption {
                 description = "The internal listening port of the app-proxy service";
+                type = types.port;
                 default = cfg.settings.api.port + 4;
                 defaultText = lib.literalExpression "cfg.settings.api.port + 4";
                 example = 8084;
@@ -396,6 +398,7 @@ in
                 description = ''
                   The internal listening port of the push notification service.
                 '';
+                type = types.port;
                 default = cfg.settings.api.port + 5;
                 defaultText = lib.literalExpression "cfg.settings.api.port + 5";
                 example = 8085;
