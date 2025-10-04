From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimai: fix bundled assets missing
Date: Sat, 04 Oct 2025 10:53:43 +0000
Message-ID: <442987.rc2403906562@nixpkgs.nixlore.dev>
In-Reply-To: <442987.patch.1422ed88014e@nixpkgs.nixlore.dev>
References: <442987@nixpkgs.nixlore.dev> <442987.patch.1422ed88014e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442987#discussion_r2403906562
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kimai.nix b/nixos/tests/kimai.nix
> @@ -17,5 +17,8 @@
>      machine.wait_for_unit("nginx.service")
>      machine.wait_for_open_port(80)
>      machine.succeed("curl -v --location --fail http://localhost/")
> +    # Make sure bundled assets are served.
> +    # https://github.com/NixOS/nixpkgs/issues/442208
> +    machine.succeed("curl -v --location --fail http://localhost/bundles/tabler/tabler.css?23300")

Is this `?` just for cache busting or…? I would assume _should_ be okay to drop the query parameter or will this need to change with each `kimai` update?
