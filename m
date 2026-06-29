From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing-relay: add cert and key option
Date: Mon, 29 Jun 2026 16:32:16 +0000
Message-ID: <513794.c4834807503@nixpkgs.nixlore.dev>
In-Reply-To: <513794@nixpkgs.nixlore.dev>
References: <513794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513794#issuecomment-4834807503
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are your permissions on the key/cert files you're passing? I get an error in the `ExecStartPre` copy when passing these files from `sops-nix`:

```
Jun 29 15:38:38 wilem fm3bk7b1si1szh4z777dlp417xzgm175-syncthing-relay-copy-keys[79315]: install: cannot open '/run/secrets/syncthing-relay/cert' for reading: Permission denied
Jun 29 15:38:38 wilem fm3bk7b1si1szh4z777dlp417xzgm175-syncthing-relay-copy-keys[79316]: install: cannot open '/run/secrets/syncthing-relay/key' for reading: Permission denied
```

My guess is because the `sops-nix` files are owned by `root:root` and set to `0440` by default. And as this syncthing-relay systemd service uses `DynamicUser`, there's no way to set the correct owner ahead of time. I was able to get around this by using `LoadCredential`, this is basically systemd's sops: it will take in a file, and copy it with the proper permissions inside a directory for the service. The service can then read off these files:

```diff
--- syncthing-relay.nix	2026-06-29 17:50:19.842353596 +0200
+++ syncthing-relay.nix	2026-06-29 18:15:23.077520566 +0200
@@ -134,16 +134,21 @@
         DynamicUser = true;
         StateDirectory = baseNameOf dataDirectory;
 
+        LoadCredential =
+          [ ]
+          ++ optional (cfg.key != null) "key:${cfg.key}"
+          ++ optional (cfg.cert != null) "cert:${cfg.cert}";
+
         Restart = "on-failure";
         ExecStartPre =
           mkIf (cfg.cert != null || cfg.key != null)
             "${pkgs.writers.writeBash "syncthing-relay-copy-keys" ''
               install -dm700 ${dataDirectory}
               ${optionalString (cfg.cert != null) ''
-                install -Dm644 ${toString cfg.cert} ${dataDirectory}/cert.pem
+                install -Dm644 "$CREDENTIALS_DIRECTORY/cert" ${dataDirectory}/cert.pem
               ''}
               ${optionalString (cfg.key != null) ''
-                install -Dm600 ${toString cfg.key} ${dataDirectory}/key.pem
+                install -Dm600 "$CREDENTIALS_DIRECTORY/key" ${dataDirectory}/key.pem
               ''}
             ''}";
         ExecStart = "${pkgs.syncthing-relay}/bin/strelaysrv ${concatStringsSep " " relayOptions}";
```

There might be a better way of doing it, I am going off [this issue I found](https://github.com/Mic92/sops-nix/issues/198#issuecomment-2661109507).

Thanks for the patch nonetheless. I'm currently setting up a Syncthing relay and needed this functionality :raised_hands:
