From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! config: add npmRegistryOverrides option
Date: Tue, 30 Sep 2025 11:24:19 +0000
Message-ID: <447451.patch.712a4af338eb@nixpkgs.nixlore.dev>
In-Reply-To: <447451@nixpkgs.nixlore.dev>
References: <447451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447451/commits/712a4af338eb98ffc1c0c51c5f3a7a5f9fdcaa57
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/config.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index ca445f9c0ab7..c8e8a3f58590 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -148,7 +148,7 @@ let
 
         For example, an override like `"registry.npmjs.org" = "my-mirror.local/registry.npmjs.org"` will replace a URL like `https://registry.npmjs.org/foo.tar.gz` with `https://my-mirror.local/registry.npmjs.org/foo.tar.gz`.
 
-        To set the string directly, see [`npmRegistryOverridesString`)](#opt-npmRegistryOverridesString).
+        To set the string directly, see [`npmRegistryOverridesString`](#opt-npmRegistryOverridesString).
       '';
       default = { };
       example = {
@@ -157,7 +157,13 @@ let
     };
 
     npmRegistryOverridesString = mkOption {
-      type = types.nullOr types.str;
+      type = types.addCheck types.str (
+        s:
+        let
+          j = builtins.fromJSON s;
+        in
+        lib.isAttrs j && lib.all builtins.isString (builtins.attrValues j)
+      );
       description = ''
         A string containing a string with a JSON representation of NPM registry overrides for `fetchNpmDeps`.
 
