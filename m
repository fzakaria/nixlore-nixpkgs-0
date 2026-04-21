From: "kevinboulain" <kevinboulain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-exporters: add socketOpts and use for node-exporter & postfix-exporter
Date: Tue, 21 Apr 2026 09:13:13 +0000
Message-ID: <510391.c4287321655@nixpkgs.nixlore.dev>
In-Reply-To: <510391@nixpkgs.nixlore.dev>
References: <510391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510391#issuecomment-4287321655
X-GitHub-Login: kevinboulain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I guess if you have already two people reporting incompatibilities (when using hostnames or IPv6 addresses) it might be better to understand the set of use cases that would be broken by such a direct port to a systemd socket.
Or you could keep but emit a deprecation warning for `services.prometheus.exporters.node.listenAddress` and have a `services.prometheus.exporters.node.listenStream` if the systemd socket is important (I haven't given it much thought).
