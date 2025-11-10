From: "husjon" <husjon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: configure the user and group nut should be built with
Date: Mon, 10 Nov 2025 20:29:41 +0000
Message-ID: <460445.c3513780028@nixpkgs.nixlore.dev>
In-Reply-To: <460445@nixpkgs.nixlore.dev>
References: <460445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460445#issuecomment-3513780028
X-GitHub-Login: husjon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The user and group creation is handled when the user sets the `power.ups.upsmon.user` and `power.ups.upsmon.group` options, both defaulted to `nutmon` (as part of [modules/services/monitoring/ups.nix#L715-L719](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/services/monitoring/ups.nix#L715-L719)).

This does however raise another question; Since the package is built by Hydra, and the pre-built package is then presented to the user it will be built using the `nutmon` user and cannot be changed unless the user builds it themselves. This could cause an issue if the user sets `power.ups.upsmon.user` to something other than `nutmon`. :thinking: 

I'm not entirely sure how to handle that so I'll have to wait for a comment from the reviewers.
