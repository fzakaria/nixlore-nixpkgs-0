From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/opencloud: config error prevents start on new install
Date: Tue, 03 Feb 2026 15:09:51 +0000
Message-ID: <485275.c3841912672@nixpkgs.nixlore.dev>
In-Reply-To: <485275@nixpkgs.nixlore.dev>
References: <485275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485275#issuecomment-3841912672
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a similar issue, but instead of the being the issue I'm not being able to login. It could be due to the wiki being out of date/incomplete, but at the same time documentation for opencloud is a bit sparse.

```nix
        services.opencloud = {
          enable = true;
          address = "0.0.0.0";
          url = "https://cloud.thor.lan";
          environment = {
            OC_LOG_LEVEL = "info";
            OC_LOG_PRETTY = "true";
            OC_LOG_COLOR = "true";
            OC_INSECURE = "true";
            PROXY_TLS = "false";
            OVERWRITEPROTOCOL = "https";
            STORAGE_USERS_POSIX_WATCH_FS = "true";
            FRONTEND_CHECK_FOR_UPDATES = "false";
            INITIAL_ADMIN_PASSWORD = "admin";
          };
          # environmentFile = "/run/keys/opencloud.env";
        };
```

With that config, opencloud starts up and I can get to the login page I get an error about invalid credentials and see this in the logs

```
Feb 03 10:08:53 opencloud opencloud[435]: 2026-02-03T10:08:53-05:00 ERR invalid credentials bind_dn=uid=admin,ou=users,o=libregraph-idm line=github.com/opencloud-eu/opencloud/pkg/log/logrus_wrapper.go:50 op=bind remote_addr=127.0.0.1:57520 service=idm
```

Quick edit: If it is helpful here is what I'm doing for my config at the moment: https://git.sr.ht/~vendion/vendionOS/tree/master/item/hosts/common/optional/containers/opencloud.nix I'm not sure if the fact that I'm trying to run it in a container isn't helping.
