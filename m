From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: init
Date: Tue, 11 Aug 2026 10:46:37 +0000
Message-ID: <511659.rc3757252583@nixpkgs.nixlore.dev>
In-Reply-To: <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
References: <511659@nixpkgs.nixlore.dev> <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511659#discussion_r3757252583
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kvrocks.nix b/nixos/tests/kvrocks.nix
> @@ -0,0 +1,22 @@
> [...]
> +    let
> +      inherit (nodes.machine.services) kvrocks;
> +    in
> +    ''
> +      start_all()
> +      machine.wait_for_unit("kvrocks")
> +      machine.wait_for_open_port(${toString kvrocks.settings.port})
> +      machine.succeed("${pkgs.redis}/bin/redis-cli -p ${toString kvrocks.settings.port} ping | grep PONG")

Maybe this test could be extended just a little bit more to set and get a value, just to verify that persistence is working as expected? That way, it would be easier to test that storing data in a non-standard location is working seamlessly
