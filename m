From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: Refactor options and output
Date: Mon, 20 Jul 2026 13:50:41 +0000
Message-ID: <512577.r4735529061@nixpkgs.nixlore.dev>
In-Reply-To: <512577@nixpkgs.nixlore.dev>
References: <512577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512577#pullrequestreview-4735529061
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good to me. Could not find any breaking/unwanted changes and the modernisation of the nspawn.nix file looks great in my opinion.

Only difference I found is that a 'disabled' container ('systemd.nspawn.<name>.enable = false` previously produced a `/etc/systemd/nspawn/<name>.nspawn` symlink to `/dev/null`, where as now this disabled container is just omitted completely.
I think in the context of supporting imperative containers this also makes much sense and is probably intended behaviour, but I didn't see it explicitly being mentioned, so I wanted to here.

Having /etc/systemd/nspawn a writeable directory aligns with the necessary steps laid out in RFC 108 (https://github.com/NixOS/rfcs/blob/master/rfcs/0108-nixos-containers.md) to support a rewrite of nixos-containers.

Reviewed-by: axodentally <axodentally@users.noreply.github.com>
