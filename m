From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services/calibre-server: use cfg.package in systemPackages
Date: Sat, 20 Dec 2025 17:42:32 +0000
Message-ID: <472765.patch.ecce2488159d@nixpkgs.nixlore.dev>
In-Reply-To: <472765@nixpkgs.nixlore.dev>
References: <472765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472765/commits/ecce2488159de02122bfac50593b68a1fbe3aa94
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, when overriding `services.calibre.package` (e.g. to unset cuda/rocmSupport as it pulls in torch transitively), it still added `pkgs.calibre` to `environment.systemPackages` instead of the override. This commit makes it use `cfg.package` instead.
---
 nixos/modules/services/misc/calibre-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/calibre-server.nix b/nixos/modules/services/misc/calibre-server.nix
index 10da80b8c498..df36c41d1e71 100644
--- a/nixos/modules/services/misc/calibre-server.nix
+++ b/nixos/modules/services/misc/calibre-server.nix
@@ -155,7 +155,7 @@ in
 
     };
 
-    environment.systemPackages = [ pkgs.calibre ];
+    environment.systemPackages = [ cfg.package ];
 
     users.users = lib.optionalAttrs (cfg.user == "calibre-server") {
       calibre-server = {
