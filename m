From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: init module
Date: Fri, 08 May 2026 12:18:24 +0000
Message-ID: <470366.c4406335496@nixpkgs.nixlore.dev>
In-Reply-To: <470366@nixpkgs.nixlore.dev>
References: <470366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470366#issuecomment-4406335496
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO this is actually a really major issue

It's an issue, though I feel like it's not a *major* issue. Fundamentally, it's a consequence of the entire `enable` system. `enable = false` doesn't mean "make it not enabled", it means "do not actively enable it". This isn't the only module that has this kind of edge-case, I don't think, so it's not like this module is a standout in that way. Also, it only stays on until a reboot anyways, and you *can* just run `echo 0 > /sys/module/zswap/parameters/enabled` to force it off anyways (regardless of your config settings).

Kinda the only way to address this issue without preventing users from adjusting these kernel params and sysfs directly from their config would be to have a way to run a command **only** when switching from one config with it enabled to another config with it disabled. If it also ran the command when switching between two configs with it disabled, that could still cause problems. AFAIK, there's no such system currently, though I could be wrong about that.
