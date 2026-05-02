From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 02 May 2026 05:05:20 +0000
Message-ID: <446307.c4363010475@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4363010475
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated to the latest version of your branch and now I'm getting another permission denied error:

```
May 01 21:53:23 haddock crowdsec-setup[693611]: Creating directories...
May 01 21:53:23 haddock crowdsec-setup[693617]: mkdir: cannot create directory ‘/var/lib/crowdsec/data’: Permission denied
May 01 21:53:23 haddock systemd[1]: crowdsec-setup.service: Main process exited, code=exited, status=1/FAILURE
```

I tried wiping and restoring the configuration and data directory with `systemd-tmpfiles --create` to no avail.

Oddly enough `/var/lib/crowdsec/data` does exist.

Here's my config: https://gist.github.com/poperigby/8c1626f59e0be188f913fc1d330503ad
