From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: add options for all secret files
Date: Fri, 12 Sep 2025 15:55:56 +0000
Message-ID: <429983.c3285829966@nixpkgs.nixlore.dev>
In-Reply-To: <429983@nixpkgs.nixlore.dev>
References: <429983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429983#issuecomment-3285829966
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also note that the approach you used here is unnecessarily indirect and also incomplete.

Indirect, because `ADMIN_USERNAME`, `ADMIN_PASSWORD` and `OAUTH2_CLIENT_SECRET` all have `_FILE` variants that should be used instead of `export` with `$(< )` in `systemd.services.miniflux.script`.

Incomplete, because you forgot a bunch of additional secrets. In my opinion this should have been a free-form secrets option, similar to `services.miniflux.config`, with RFC42 in mind.

I, too, don't understand why you decided to go with `PGPASS` over `DATABASE_URL` or `DATABASE_URL_FILE`.

Either way, for those that may find this in the future or whatever, you can use e.g.
```nix
{
  services.miniflux.config.OAUTH2_CLIENT_SECRET_FILE = "/run/credentials/miniflux.service/OAUTH2_CLIENT_SECRET";
  systemd.services.miniflux.serviceConfig.LoadCredential = [
    "OAUTH2_CLIENT_SECRET:/run/secrets/miniflux/oauth2-client-secret"
  ];
}
```
or even `"%d/OAUTH2_CLIENT_SECRET"` instead of `"/run/credentials/miniflux.service/OAUTH2_CLIENT_SECRET"`, but that's an implementation detail.
