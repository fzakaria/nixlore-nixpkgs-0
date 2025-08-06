From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/onlyoffice:_`services.onlyoffice.enableExampleServer`?= =?utf-8?q?_option_has_no_effect_=E2=80=93_example_server_missing?=
Date: Wed, 06 Aug 2025 11:34:24 +0000
Message-ID: <431301.c3159790375@nixpkgs.nixlore.dev>
In-Reply-To: <431301@nixpkgs.nixlore.dev>
References: <431301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431301#issuecomment-3159790375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * A systemd service `onlyoffice-example-server.service` or `ds-example.service` like on debian distro should be created:
> 
> ```
> ### /usr/lib/systemd/system/ds-example.service
>  [Unit]
>  Description=Docs Example
>  After=network.target syslog.target
> 
>  [Service]
>  Type=simple
>  User=ds
>  Group=ds
>  WorkingDirectory=/var/www/onlyoffice/documentserver-example
>  ExecStart=/bin/sh -c 'exec /var/www/onlyoffice/documentserver-example/example 2>&1 | tee -a /var/log/onlyoffice/documentserver-xample/out.log'
>  Environment=NODE_ENV=production-linux NODE_CONFIG_DIR=/etc/onlyoffice/documentserver-example NODE_DISABLE_COLORS=1
> 
>  Restart=always
>  RestartSec=30
> 
>  # Give up if ping don't get an answer
>  TimeoutSec=600
> 
>  [Install]
> ```

Indeed that is missing in the module.

Can you create a PR with that?

But we need to clean up the service before we can use it. The tee logging part is awful and needs to go. We also do not want to exec /bin/sh, TimeoutSec seems unnecessary for us. We can probably strip most of those things and just want to execute example under onlyoffice user with the envs.
