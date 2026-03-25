From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 25 Mar 2026 22:03:50 +0000
Message-ID: <446307.c4130130017@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4130130017
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried deleting etc and var and restarting crowdsec-setup:
> 
> ```
> mars 25 22:27:04 mjolnir crowdsec-setup[250002]: Creating directories...
> mars 25 22:27:04 mjolnir crowdsec-setup[250002]: Installing notification plugins...
> mars 25 22:27:04 mjolnir crowdsec-setup[250002]: Creating files...
> mars 25 22:27:04 mjolnir crowdsec-setup[250002]: Updating hub...
> mars 25 22:27:04 mjolnir crowdsec-setup[250019]: Error: while reading yaml file: open /etc/crowdsec/config.yaml: no such file or directory
> mars 25 22:27:04 mjolnir systemd[1]: crowdsec-setup.service: Main process exited, code=exited, status=1/FAILURE
> ```
> 
> ```
>  sudo lsd -la /etc/crowdsec --tree
> drwxr-x--- crowdsec crowdsec  44 B  Wed Mar 25 22:26:34 2026  crowdsec
> drwxr-x--- crowdsec crowdsec   0 B  Wed Mar 25 22:26:34 2026 ├──  acquis.d
> drwxr-x--- crowdsec crowdsec   0 B  Wed Mar 25 22:26:34 2026 ├──  console
> drwxr-x--- crowdsec crowdsec 256 B  Wed Mar 25 22:27:04 2026 └──  plugins
> .r-xr-x--x crowdsec crowdsec  16 MB Wed Mar 25 22:27:04 2026     ├──  notification-dummy
> .r-xr-x--x crowdsec crowdsec  17 MB Wed Mar 25 22:27:04 2026     ├──  notification-email
> .r-xr-x--x crowdsec crowdsec  16 MB Wed Mar 25 22:27:04 2026     ├──  notification-file
> .r-xr-x--x crowdsec crowdsec  16 MB Wed Mar 25 22:27:04 2026     ├──  notification-http
> .r-xr-x--x crowdsec crowdsec  16 MB Wed Mar 25 22:27:04 2026     ├──  notification-sentinel
> .r-xr-x--x crowdsec crowdsec  17 MB Wed Mar 25 22:27:04 2026     ├──  notification-slack
> .r-xr-x--x crowdsec crowdsec  16 MB Wed Mar 25 22:27:04 2026     └──  notification-splunk
> ```

What? That doesn't make sense. The config file should be there. I added the two config files to `environment.etc`? Can you please rebuild your system again? How did you rebuild it?
