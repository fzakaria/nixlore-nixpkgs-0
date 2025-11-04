From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixos/automx2: use `DynamicUser=` for service
Date: Tue, 04 Nov 2025 16:19:41 +0000
Message-ID: <458518.patch.499b3e037b9e@nixpkgs.nixlore.dev>
In-Reply-To: <458518@nixpkgs.nixlore.dev>
References: <458518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458518/commits/499b3e037b9e1081ea6b8f0b39214f12c28fcc92
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/automx2.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
index 90a235815bf8..723db548d4a2 100644
--- a/nixos/modules/services/mail/automx2.nix
+++ b/nixos/modules/services/mail/automx2.nix
@@ -93,6 +93,7 @@ in
         }/bin/flask run --host=127.0.0.1 --port=${toString cfg.port}";
         Restart = "always";
         StateDirectory = "automx2";
+        DynamicUser = true;
         User = "automx2";
         WorkingDirectory = "/var/lib/automx2";
       };
@@ -102,14 +103,6 @@ in
       };
       wantedBy = [ "multi-user.target" ];
     };
-
-    users = {
-      groups.automx2 = { };
-      users.automx2 = {
-        group = "automx2";
-        isSystemUser = true;
-      };
-    };
   };
 
   imports = [
