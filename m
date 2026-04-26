From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pihole-ftl: fix setup script to add allow and block lists
Date: Sun, 26 Apr 2026 16:02:01 +0000
Message-ID: <501100.c4322428606@nixpkgs.nixlore.dev>
In-Reply-To: <501100@nixpkgs.nixlore.dev>
References: <501100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501100#issuecomment-4322428606
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's this thread for requesting PR reviews if you need some eyes on https://discourse.nixos.org/t/prs-ready-for-review/3032/5447

As mentioned I don't have permission to merge myself.

> Can we look into writing to the DB directly and bypassing the API? Should be a more robust solution.

IMO it makes more sense to use the officially implemented method in the setup scripts. Pi-hole is already a rather bodgy project, better to not try to mess with its internals. The problem here was the lack of unit tests (nixpkgs doesn't fully support tests which require network requests), and that upstream apparently made a breaking change.
