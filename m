From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret2: init module
Date: Tue, 28 Apr 2026 08:22:52 +0000
Message-ID: <512297.c4333530292@nixpkgs.nixlore.dev>
In-Reply-To: <512297@nixpkgs.nixlore.dev>
References: <512297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512297#issuecomment-4333530292
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not quite clear to me what this actually does

It's a DPI bypass tool, that mangles outgoing packets in very specific ways to fool DPI systems, while still being accepted by the remote end. More specifically, it's the existing Zapret that is already in NixOS (`services.zapret`), by the same developer, but rewritten to be more modular and extensible with Lua.

> and the upstream repo is all in Russian.

Here's an English version (albeit AI translated) of the manual: https://github.com/bol-van/zapret2/blob/master/docs/manual.en.md#introduction

> Could you please add some usage examples and explanation to the NixOS documentation?

There is already examples and explanations for each option individually. Perhaps you mean like a `meta.doc` documentation file? I will try to write one.

> With networking services it's often quite tricky, but do you think you could construct a NixOS test for this module?

I can add a test for config generation and that the service starts up and doesn't crash, but I don't know how I would test the actual functionality of DPI bypassing. It would be very complex, it would need at least a router VM (runs the DPI), a client VM (runs Zapret2), and a server VM (runs e.g. nginx). Then the router VM tries to run some software to block connections to the server (suricata?) and then we test from the client VM that the connection to the server should still succeed. Of course it might be on-and-off if suricata updates their detection methods. I can try to make such a test but it will take a while.
