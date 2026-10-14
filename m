From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/56] nixos/fluxer: format bools correctly
Date: Wed, 14 Oct 2026 17:11:14 +0000
Message-ID: <574069.patch.2566afdd018e@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/2566afdd018ede14ef71a97b406cf76919224a69
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/fluxer/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
index 6c9e09eea35f..9c28c27f9527 100644
--- a/nixos/modules/services/web-apps/fluxer/default.nix
+++ b/nixos/modules/services/web-apps/fluxer/default.nix
@@ -93,6 +93,8 @@ let
   # we remap these to take advantage of LoadCredential
   isSecret = value: builtins.isAttrs value && value ? file;
 
+  valToString = val: if builtins.typeOf val == "bool" then lib.boolToString val else toString val;
+
   settingsToEnvVars =
     attrs:
     let
@@ -100,7 +102,7 @@ let
     in
     lib.listToAttrs (
       (lib.mapAttrsToListRecursiveCond (n: v: !lib.isDerivation v) (
-        path: value: lib.nameValuePair (pathToEnvVar path) (toString value)
+        path: value: lib.nameValuePair (pathToEnvVar path) (valToString value)
       ) nonSecretAttrs)
       ++ (remapSecretEnvVars attrs)
     )
