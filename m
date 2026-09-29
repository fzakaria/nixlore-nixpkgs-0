From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Tue, 29 Sep 2026 22:01:46 +0000
Message-ID: <541612.rc4138794547@nixpkgs.nixlore.dev>
In-Reply-To: <541612.rc4135348583@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev> <541612.rc4135348583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#discussion_r4138794547
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/whisparr.nix b/nixos/tests/whisparr.nix
> @@ -0,0 +1,22 @@
> [...]
> +    { nodes, ... }:
> +    let
> +      cfg = nodes.machine.services.whisparr;
> +    in
> +    ''
> +      machine.wait_for_unit("whisparr.service")
> +      machine.wait_for_open_port(${toString cfg.settings.server.port})
> +      machine.wait_until_succeeds("curl --fail http://localhost:${toString cfg.settings.server.port}/")

I added subtests hitting the `/ping` and `/api/v3/system/status` endpoints, which seem to be the documented "basic checks" endpoints for anyone/an authenticated user, respectively. Let me know if you had something else in mind. Happy to add more.
