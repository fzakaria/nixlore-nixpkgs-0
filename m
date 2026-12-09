From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/ibus: register custom XKB layouts with IBus
Date: Wed, 09 Dec 2026 22:45:01 +0000
Message-ID: <600069.patch.0cd220d1711a@nixpkgs.nixlore.dev>
In-Reply-To: <600069@nixpkgs.nixlore.dev>
References: <600069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600069/commits/0cd220d1711ac3355f9e17f7ec4a1388a2ff14f8
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/ibus.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
index a179fec0169e..f95ace1b164c 100644
--- a/nixos/modules/i18n/input-method/ibus.nix
+++ b/nixos/modules/i18n/input-method/ibus.nix
@@ -7,7 +7,11 @@
 let
   imcfg = config.i18n.inputMethod;
   cfg = imcfg.ibus;
-  ibusPackage = pkgs.ibus-with-plugins.override { plugins = cfg.engines; };
+  xkb = config.services.xserver.xkb;
+  ibusPackage = pkgs.ibus-with-plugins.override {
+    plugins = cfg.engines;
+    xkbRules = if xkb.extraLayouts == { } then null else "${xkb.dir}/rules/evdev.xml";
+  };
   ibusEngine = lib.types.mkOptionType {
     name = "ibus-engine";
     inherit (lib.types.package) descriptionClass merge;
