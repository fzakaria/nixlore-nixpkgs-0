From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mpd: allow setting null nonBlockSettings
Date: Sun, 01 Feb 2026 09:57:02 +0000
Message-ID: <485884.patch.eb6cee5bc1c3@nixpkgs.nixlore.dev>
In-Reply-To: <485884@nixpkgs.nixlore.dev>
References: <485884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485884/commits/eb6cee5bc1c3344547f45dc4a2a5496c2ab636d1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/mpd.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index 909f78d9a04e..fa19da5a2e86 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -26,7 +26,9 @@ let
           "\"" + (toString v) + "\""
       )
     ) a;
-  nonBlockSettings = lib.filterAttrs (n: v: !(builtins.isAttrs v || builtins.isList v)) cfg.settings;
+  nonBlockSettings = lib.filterAttrs (
+    n: v: !(builtins.isAttrs v || builtins.isList v || isNull v)
+  ) cfg.settings;
   pureBlockSettings = removeAttrs cfg.settings (builtins.attrNames nonBlockSettings);
   blocks =
     pureBlockSettings
