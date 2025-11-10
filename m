From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/services.nginx.sso: use 'DynamicUser'
Date: Mon, 10 Nov 2025 10:28:51 +0000
Message-ID: <460305.patch.513678ee6054@nixpkgs.nixlore.dev>
In-Reply-To: <460305@nixpkgs.nixlore.dev>
References: <460305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460305/commits/513678ee60546ae9b3199b35295a43721822e359
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we use `LoadCredential` to read secrets, we can go back to
using `DynamicUser` for the service.
---
 nixos/modules/services/security/nginx-sso.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/nixos/modules/services/security/nginx-sso.nix b/nixos/modules/services/security/nginx-sso.nix
index 00e3df1f12ae..273b860c359d 100644
--- a/nixos/modules/services/security/nginx-sso.nix
+++ b/nixos/modules/services/security/nginx-sso.nix
@@ -75,16 +75,8 @@ in
         '';
         LoadCredential = secretsReplacement.credentials;
         Restart = "always";
-        User = "nginx-sso";
-        Group = "nginx-sso";
+        DynamicUser = true;
       };
     };
-
-    users.users.nginx-sso = {
-      isSystemUser = true;
-      group = "nginx-sso";
-    };
-
-    users.groups.nginx-sso = { };
   };
 }
