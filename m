From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gdm: use previous (25.11) UIDs for gdm-greeter-N users
Date: Sat, 30 May 2026 14:12:22 +0000
Message-ID: <525968.patch.2fd6c75e4006@nixpkgs.nixlore.dev>
In-Reply-To: <525968@nixpkgs.nixlore.dev>
References: <525968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525968/commits/2fd6c75e40066222e6338b485abb3233aae0e0a5
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the previous change led to users seeing
```
warning: not applying UID change of user ‘gdm-greeter-2’ (60580 -> 60579) in /etc/passwd
warning: not applying UID change of user ‘gdm-greeter-3’ (60581 -> 60580) in /etc/passwd
warning: not applying UID change of user ‘gdm-greeter-4’ (60582 -> 60581) in /etc/passwd
```

when rebuilding with an existing GDM setup, which I didn't encounter
because I wasn't using `update-users-groups.pl`.
---
 nixos/modules/services/display-managers/gdm.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
index dd043cbf272a..3e88b3eae68a 100644
--- a/nixos/modules/services/display-managers/gdm.nix
+++ b/nixos/modules/services/display-managers/gdm.nix
@@ -45,11 +45,11 @@ let
 
   setSessionScript = pkgs.callPackage ../x11/display-managers/account-service-util.nix { };
 
-  greeterUsers = lib.genAttrs' [ null 1 2 3 4 ] (
+  greeterUsers = lib.genAttrs' [ null 2 3 4 5 ] (
     i:
     let
-      # adding 1 to create `gdm-greeter{-2,-3,-4,-5}`
-      suffix = lib.optionalString (i != null) "-${toString (i + 1)}";
+      # creating `gdm-greeter{-2,-3,-4,-5}`
+      suffix = lib.optionalString (i != null) "-${toString i}";
     in
     lib.nameValuePair "gdm-greeter${suffix}" {
       isSystemUser = true;
