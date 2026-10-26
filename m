From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: 5.8.9 -> 6.1.4
Date: Mon, 26 Oct 2026 12:12:38 +0000
Message-ID: <566901.rc4377057895@nixpkgs.nixlore.dev>
In-Reply-To: <566901.rc4376925560@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev> <566901.rc4376925560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901#discussion_r4377057895
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman/dns.nix b/nixos/tests/podman/dns.nix
> @@ -0,0 +1,65 @@
> [...]
> +                "podman run -d --network=custom --name=webserver -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -w ${pkgs.writeTextDir "index.html" "<h1>Testing</h1>"} scratchimg ${pkgs.python3}/bin/python -m http.server 8000"
> +            )
> +            node.succeed("podman ps | grep webserver")
> +            node.wait_until_succeeds(
> +                "podman run --rm --network=custom --name=client -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg ${pkgs.curl}/bin/curl http://webserver:8000 | grep Testing"
> +            )
> +            node.succeed("podman stop webserver")
> +            node.succeed("podman rm webserver")

Good idea, I added another subtest for this
