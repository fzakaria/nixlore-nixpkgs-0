From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: fix default gateway with privateNetwork
Date: Sat, 13 Jun 2026 19:02:35 +0000
Message-ID: <523016.c4699487712@nixpkgs.nixlore.dev>
In-Reply-To: <523016@nixpkgs.nixlore.dev>
References: <523016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523016#issuecomment-4699487712
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change caused a regression for me when upgrading to 26.05.
I'm using systemd-networkd inside my containers. By defining eth0 in networking.interfaces, this brings eth0 management under systemd-networkd's control, where it would previously be left untouched by it. Since only the address for the interface is defined and no routes, my container is left without a route to the parent (hostAddress).

This means we either have to not touch eth0 from declarative config at all (leave its setup to the imperative containerInit script), or make sure to fully describe its setup, not the current half-inbetween situation.
