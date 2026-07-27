From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tailscale-serve: wait for backend readiness
Date: Mon, 27 Jul 2026 00:00:14 +0000
Message-ID: <546003.rc3653744769@nixpkgs.nixlore.dev>
In-Reply-To: <546003.patch.353a10a2d5cf@nixpkgs.nixlore.dev>
References: <546003@nixpkgs.nixlore.dev> <546003.patch.353a10a2d5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546003#discussion_r3653744769
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tailscale-serve.nix b/nixos/tests/tailscale-serve.nix

this test seems tricky to me because it overwrites a lot of the functionality of the module and package and then tests quite a specific and narrow property of the result, so it's not clear how much of the actual functionality is involved and whether test failures are typically going to come from bugs in the module or in the test

I would like to see more comments explaining what the overall idea behind the test is; I would also personally find it useful to see the specifics explained a bit more, e.g. why you need to clear out all the dependency links

but also if we can find a way to test this without overriding or replacing so much I would prefer that. one idea is whether we can set `services.tailscale.package` rather than overriding `path` and `ExecStart`
