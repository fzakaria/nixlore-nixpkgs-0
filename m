From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/headscale: Config file is not generated based on settings option
Date: Tue, 15 Sep 2026 12:17:22 +0000
Message-ID: <558017.c5680011948@nixpkgs.nixlore.dev>
In-Reply-To: <558017@nixpkgs.nixlore.dev>
References: <558017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558017#issuecomment-5680011948
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


`$ headscale serve --help`
```
Launches the headscale server

Usage:
  headscale serve [flags]

Flags:
  -h, --help   help for serve

Global Flags:
  -c, --config string   config file (default is /etc/headscale/config.yaml)
```
by starting the service with `--config ${cfg.configFile}`, the default is overridden. `headscale configtest` still uses the old default, so to actually use it you'll need to pass --config `configFile`. To find the actual config file your system is using, you can run
`$ systemctl cat headscale | grep ExecStart | sed 's/ExecStart=//g' | xargs cat`

can you check if your config options are in the file shown by that command?
What exactly is not working?
