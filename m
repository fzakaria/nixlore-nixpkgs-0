From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/onlyoffice: document securityNonceFile permissions
Date: Fri, 28 Nov 2025 09:27:30 +0000
Message-ID: <465889.patch.d199ea28a5c9@nixpkgs.nixlore.dev>
In-Reply-To: <465889@nixpkgs.nixlore.dev>
References: <465889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465889/commits/d199ea28a5c9b186796ce253f6bd1690fc6e10e0
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easy to make a mistake with when using a secrets management system such
as agenix
---
 nixos/modules/services/web-apps/onlyoffice.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
index 5ac94c0cefcc..2d0316761ab3 100644
--- a/nixos/modules/services/web-apps/onlyoffice.nix
+++ b/nixos/modules/services/web-apps/onlyoffice.nix
@@ -30,6 +30,10 @@ in
         ```
         set $secure_link_secret "changeme";
         ```
+
+        This file must be readable both by nginx and by the onlyoffice
+        documentserver. Since nginx is added to the onlyoffice group,
+        you may want to make the file readable to the onlyoffice group.
       '';
     };
 
