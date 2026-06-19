From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/yggdrasil: systemd unit makes empty /private-key file
Date: Fri, 19 Jun 2026 22:04:41 +0000
Message-ID: <531972.c4754989955@nixpkgs.nixlore.dev>
In-Reply-To: <531972@nixpkgs.nixlore.dev>
References: <531972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531972#issuecomment-4754989955
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought I ran into this and made this patch:

> nixos/yggdrasil: fix empty private key file
>
> `BindReadOnlyPaths=%d/...` can break with `DynamicUser=yes`.
> We can point `PrivateKeyPath` in yggdrasil's config directly
> at `$CREDENTIALS_DIRECTORY` because its location is known.

```patch
diff --git nixos/modules/services/networking/yggdrasil.nix nixos/modules/services/networking/yggdrasil.nix
index d6331eeb3326..1f50cfb23c1d 100644
--- nixos/modules/services/networking/yggdrasil.nix
+++ nixos/modules/services/networking/yggdrasil.nix
@@ -36,14 +36,9 @@ let
   # Build base configuration with systemd credential path override
   baseSettings =
     cfg.settings
-    // (
-      if effectiveKeyPath != null then
-        {
-          PrivateKeyPath = "/private-key";
-        }
-      else
-        { }
-    );
+    // lib.optionalAttrs (effectiveKeyPath != null) {
+      PrivateKeyPath = "/run/credentials/yggdrasil.service/private-key";
+    };
 
   # Remove null values that yggdrasil doesn't expect
   cleanSettings = lib.filterAttrs (n: v: v != null) baseSettings;
@@ -327,7 +322,6 @@ in
           StateDirectory = "yggdrasil";
           RuntimeDirectory = "yggdrasil";
           RuntimeDirectoryMode = "0750";
-          BindReadOnlyPaths = lib.optional (effectiveKeyPath != null) "%d/private-key:/private-key";
           LoadCredential = lib.optional (effectiveKeyPath != null) "private-key:${effectiveKeyPath}";
 
           AmbientCapabilities = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
```

But it turned out I just had not converted the file at `PrivateKeyPath` to PEM so it failed to parse.

Either way I think `BindReadOnlyPaths` is not needed here as we could just point to the path in `/run/credentials/...` directly. If this change is desired I'm happy to open a PR.
