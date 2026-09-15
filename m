From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/headscale: Config file is not generated based on settings option
Date: Tue, 15 Sep 2026 09:11:48 +0000
Message-ID: <558017.c5677679760@nixpkgs.nixlore.dev>
In-Reply-To: <558017@nixpkgs.nixlore.dev>
References: <558017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558017#issuecomment-5677679760
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked around a bit, and it looks like `/etc/headscale/config.yaml` is hardcoded to 
```yaml
%YAML 1.1
---
disable_check_updates: true
unix_socket: /run/headscale/headscale.sock
```

which is fine, since the service is started with: 
`exec ${lib.getExe cfg.package} serve --config ${cfg.configFile}`

where `configFile` contains all the actual settings. 

is there a problem you're having with configuration?
