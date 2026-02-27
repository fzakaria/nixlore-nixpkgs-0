From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper: 2.5.0 -> 3.1.0
Date: Fri, 27 Feb 2026 17:13:10 +0000
Message-ID: <493887.rc2865351274@nixpkgs.nixlore.dev>
In-Reply-To: <493887.patch.dcbe848f6d98@nixpkgs.nixlore.dev>
References: <493887@nixpkgs.nixlore.dev> <493887.patch.dcbe848f6d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493887#discussion_r2865351274
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
> @@ -40,22 +40,55 @@ in
> [...]
> +
> +            name = mkOption {
> +              type = str;
> +              default = "faster-whisper";
> +              description = ''
> +                The advertised name for zeroconf discovery.
> +              '';
> +            };

What do you think about including the instance name in zeroconf by default?
It's not the upstream default but makes sense considering that you can't specify an instance in NixOS without giving it a name.
It could probably be implemented like this (not tested):
```diff
diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
index c96b29ff935f..8d6d97f5daf0 100644
--- a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
+++ b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
@@ -36,7 +36,7 @@ in
       description = ''
         Attribute set of wyoming-faster-whisper instances to spawn.
       '';
-      type = attrsOf (submodule {
+      type = attrsOf (submodule ({ name, ... }: {
         options = {
           enable = mkEnableOption "Wyoming faster-whisper server";
 
@@ -47,7 +47,7 @@ in
 
             name = mkOption {
               type = str;
-              default = "faster-whisper";
+              default = "faster-whisper-${name}";
               description = ''
                 The advertised name for zeroconf discovery.
               '';
@@ -285,7 +285,7 @@ in
             '';
           };
         };
-      });
+      }));
     };
   };
```
