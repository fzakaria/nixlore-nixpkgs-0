From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services/monitoring/prometheus/exporters/node: use socket activation
Date: Wed, 15 Apr 2026 18:36:30 +0000
Message-ID: <510379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510379
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/prometheus/node_exporter/pull/2393, node-exporter can be socket-activated, by running it with the `--web.systemd-socket` option.

We should always run it like that, and move our `listenAddress` and `port` options to a `.socket` file instead.

As a followup, we can then allow specifying other listening options, as using `.socket` makes listening on unix domain sockets trivially possible too.

The machinery we use to expose all exporter modules might need some tweaking, it seems right now we only set `serviceOpts` there, and I don't know if there's a way to also describe a .socket alongside.

cc @benley @fpletz @globin @Frostman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510379
