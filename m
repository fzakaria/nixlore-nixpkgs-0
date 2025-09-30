From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/48] nixos/modules/services/networking/privoxy: refactor ageType
Date: Tue, 30 Sep 2025 17:03:08 +0000
Message-ID: <447536.patch.5b78f6697619@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/5b78f6697619fdfb21a39dc157b4ad518c5a4b7d
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/privoxy.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/privoxy.nix b/nixos/modules/services/networking/privoxy.nix
index 35ad8a4efae7..ecfe10efa093 100644
--- a/nixos/modules/services/networking/privoxy.nix
+++ b/nixos/modules/services/networking/privoxy.nix
@@ -39,10 +39,12 @@ let
       '';
     };
 
-  ageType = types.str // {
-    check = x: isString x && (builtins.match "([0-9]+([smhdw]|min|ms|us)*)+" x != null);
-    description = "tmpfiles.d(5) age format";
-  };
+  ageType = types.str.extend (
+    final: prev: {
+      check = x: isString x && (builtins.match "([0-9]+([smhdw]|min|ms|us)*)+" x != null);
+      description = "tmpfiles.d(5) age format";
+    }
+  );
 
   configFile = pkgs.writeText "privoxy.conf" (
     concatStrings (
