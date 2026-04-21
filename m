From: "kevinboulain" <kevinboulain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-exporters: add socketOpts and use for node-exporter & postfix-exporter
Date: Tue, 21 Apr 2026 08:39:31 +0000
Message-ID: <510391.c4287106170@nixpkgs.nixlore.dev>
In-Reply-To: <510391@nixpkgs.nixlore.dev>
References: <510391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510391#issuecomment-4287106170
X-GitHub-Login: kevinboulain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, what was allowed by node-exporter under `--web.listen-address` isn't necessarily what systemd allows under `ListenStream`:
```
systemd[1]: /etc/systemd/system/prometheus-node-exporter.socket:4: Failed to parse address value in 'localhost:9100', ignoring: Invalid argument
systemd[1]: prometheus-node-exporter.socket: Unit has no Listen setting (ListenStream=, ListenDatagram=, ListenFIFO=, ...). Refusing.
```

Source:
```nix
services.prometheus.exporters.node = {
  enable = true;
  listenAddress = "localhost";
};
```
