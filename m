From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-exporters: add socketOpts and use for node-exporter & postfix-exporter
Date: Sat, 18 Apr 2026 11:11:09 +0000
Message-ID: <510391.c4273511176@nixpkgs.nixlore.dev>
In-Reply-To: <510391@nixpkgs.nixlore.dev>
References: <510391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510391#issuecomment-4273511176
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching into this change makes for a bumpy ride.

```
systemd[1]: prometheus-node-exporter.socket: Socket service prometheus-node-exporter.service already active, refusing
systemd[1]: Failed to listen on prometheus-node-exporter.socket.
```

```
node_exporter[458808]: time=2026-04-18T10:57:03.913Z level=INFO source=tls_config.go:299 msg="Listening on systemd activated listeners instead of port listeners.
node_exporter[458808]: time=2026-04-18T10:57:03.913Z level=ERROR source=node_exporter.go:248 msg="no socket activation file descriptors found"
systemd[1]: prometheus-node-exporter.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: prometheus-node-exporter.service: Failed with result 'exit-code'.
```

A manual restart of the socket unit fixes this, but this looks like we lack something in switch-to-configuration.
