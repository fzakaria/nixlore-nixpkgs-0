From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/ibus: register custom XKB layouts with IBus
Date: Wed, 09 Dec 2026 22:45:01 +0000
Message-ID: <600069.patch.92d79501f107@nixpkgs.nixlore.dev>
In-Reply-To: <600069@nixpkgs.nixlore.dev>
References: <600069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600069/commits/92d79501f1078d821c9d3b25a7bc340503500e00
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/ibus.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
index a179fec0169e..5a0087469aba 100644
--- a/nixos/modules/i18n/input-method/ibus.nix
+++ b/nixos/modules/i18n/input-method/ibus.nix
@@ -7,7 +7,15 @@
 let
   imcfg = config.i18n.inputMethod;
   cfg = imcfg.ibus;
-  ibusPackage = pkgs.ibus-with-plugins.override { plugins = cfg.engines; };
+  xkb = config.services.xserver.xkb;
+  ibusPackage = pkgs.ibus-with-plugins.override (
+    {
+      plugins = cfg.engines;
+    }
+    // lib.optionalAttrs (xkb.extraLayouts != { }) {
+      xkbRules = "${xkb.dir}/rules/evdev.xml";
+    }
+  );
   ibusEngine = lib.types.mkOptionType {
     name = "ibus-engine";
     inherit (lib.types.package) descriptionClass merge;
