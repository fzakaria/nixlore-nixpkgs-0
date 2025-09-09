From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/calibre-web: could not enable to calibre-web service on master branch
Date: Tue, 09 Sep 2025 15:11:49 +0000
Message-ID: <441359.c3271170632@nixpkgs.nixlore.dev>
In-Reply-To: <441359@nixpkgs.nixlore.dev>
References: <441359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441359#issuecomment-3271170632
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry about this. i messed up in https://github.com/NixOS/nixpkgs/pull/432604 (environment should be put in the outer attrset), i'll push a fix in a minute

btw, the workaround above shouldn't work because the cps directory is managed by `CACHE_DIR` env var, and without setting it, all books' cover image will not show up at all...

please lmk if this works or not:
```nix
systemd.services.calibre-web.serviceConfig.environment = lib.mkForce "";
systemd.services.calibre-web.environment.CACHE_DIR = "/var/cache/calibre-web";
```
