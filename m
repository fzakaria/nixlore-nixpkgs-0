From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing-relay: add cert and key option
Date: Wed, 07 Oct 2026 11:29:16 +0000
Message-ID: <513794.rc4206323504@nixpkgs.nixlore.dev>
In-Reply-To: <513794.rc4199504469@nixpkgs.nixlore.dev>
References: <513794@nixpkgs.nixlore.dev> <513794.rc4199504469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513794#discussion_r4206323504
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
> @@ -142,9 +158,23 @@ in
> [...]
> -        LoadCredential = optional (cfg.token != null) "token:${cfg.token}";
> +        LoadCredential =
> +          optional (cfg.token != null) "token:${cfg.token}"
> +          ++ optional (cfg.key != null) "key:${cfg.key}"
> +          ++ optional (cfg.cert != null) "cert:${cfg.cert}";
>  
>          Restart = "on-failure";
> +        ExecStartPre =

Can confirm [it works](https://github.com/Sighery/dotfiles/commit/3111f68f3db66f9455f239aef814b3206989a3d0). Running the latest changes + this `preStart` change on my server as I write.

@rhoriguchi Here the patch, hope you don't mind :sweat_smile: 

```diff
diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
index 958d2b6ad..c8488733f 100644
--- a/nixos/modules/services/networking/syncthing-relay.nix
+++ b/nixos/modules/services/networking/syncthing-relay.nix
@@ -164,19 +164,18 @@ in
           ++ optional (cfg.cert != null) "cert:${cfg.cert}";
 
         Restart = "on-failure";
-        ExecStartPre =
-          mkIf (cfg.cert != null || cfg.key != null)
-            "${pkgs.writers.writeBash "syncthing-relay-copy-keys" ''
-              install -dm700 ${dataDirectory}
-              ${optionalString (cfg.cert != null) ''
-                install -Dm644 "$CREDENTIALS_DIRECTORY/cert" ${dataDirectory}/cert.pem
-              ''}
-              ${optionalString (cfg.key != null) ''
-                install -Dm600 "$CREDENTIALS_DIRECTORY/key" ${dataDirectory}/key.pem
-              ''}
-            ''}";
       };
 
+      preStart = mkIf (cfg.cert != null || cfg.key != null) ''
+        install -dm700 ${dataDirectory}
+        ${optionalString (cfg.cert != null) ''
+          install -Dm644 "$CREDENTIALS_DIRECTORY/cert" ${dataDirectory}/cert.pem
+        ''}
+        ${optionalString (cfg.key != null) ''
+          install -Dm644 "$CREDENTIALS_DIRECTORY/key" ${dataDirectory}/key.pem
+        ''}
+      '';
+
       script = ''
         ${pkgs.syncthing-relay}/bin/strelaysrv \
           ${optionalString (cfg.token != null) ''-token="$(cat $CREDENTIALS_DIRECTORY/token)"''} \

```

---

I also tried `enableStrictShellChecks` but it's currently a no-go. It fails on my `cat $CREDENTIALS_DIRECTORY/token` call in the `script` attribute. This is not too bad because `$CREDENTIALS_DIRECTORY` is created by Systemd, so I don't expect it to ever have special characters or spaces, but I'd say we leave it out of this PR, and I make a separate one with that fix and enabling the shell checks in the meanwhile.

```
Output paths:
  /nix/store/096lr9plm0nhwlk34n757xk6avy3czms-unit-script-syncthing-relay-start
Last 10 log lines:
>
> In /nix/store/096lr9plm0nhwlk34n757xk6avy3czms-unit-script-syncthing-relay-start/bin/syncthing-relay-start line 9:
>   -token="$(cat $CREDENTIALS_DIRECTORY/token)" \
>                 ^--------------------^ SC2086 (info): Double quote to prevent globbing and word splitting.
>
> Did you mean:
>   -token="$(cat "$CREDENTIALS_DIRECTORY"/token)" \
>
> For more information:
>   https://www.shellcheck.net/wiki/SC2086 -- Double quote to prevent globbing ...
```
