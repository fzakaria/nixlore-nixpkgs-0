From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Tue, 01 Sep 2026 22:16:12 +0000
Message-ID: <540863.r5083612871@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#pullrequestreview-5083612871
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260901221612.UDkehbuI7jQbfF8USvWcyYwWxWSmVb9ayMnzaQmsee8@z>

Overall, I have very big arguments to doing this, as this doesn't solve the problem of sync issues mentioned multiple times between home-manager, nix-darwin, finix, etc. I think really the solution is splitting the finix, systemd implementation into a set of defined options in lib/services would solve the problem. Because it allows you to have a single source of truth for service semantics (eg. linking to nixpkgs-unstable), decouples the option definitions from the service managers meaning a much more stable api/standardized for anything built with a systemd API & allows potential in the future to have one module system with init systems defined.

Maybe others can agree, but this is just a really bad Idea if our aim is to have one module system in future for nixpkgs.
