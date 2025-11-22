From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] knot-resolver{,-manager}_6: init at 6.0.16 and nixos/knot-resolver: init
Date: Sat, 22 Nov 2025 19:50:26 +0000
Message-ID: <463467.c3567001482@nixpkgs.nixlore.dev>
In-Reply-To: <463467@nixpkgs.nixlore.dev>
References: <463467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463467#issuecomment-3567001482
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though there's a caveat that some (unusual) changes aren't allowed to do by a reload, and you need to restart the service in that case. (location of management API, garbage collector config, graphite bridge)

To the best of my knowledge, there isn't really something in NixOS that really allows this (the best way would be an extra unit that _somehow_ determines whether knot-resolver would need to be reloaded). I and at work we also have several scenarios (like adding/removing listen addresses) for which we want to have reloads instead of restarts. We could (obviously) hide that feature behind a NixOS option that has a warning that some config settings won't be applied until someone manually restarts the systemd service.
