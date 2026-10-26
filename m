From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: 5.8.9 -> 6.1.4
Date: Mon, 26 Oct 2026 11:56:11 +0000
Message-ID: <566901.rc4376925560@nixpkgs.nixlore.dev>
In-Reply-To: <566901.patch.97d1692abbdf@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev> <566901.patch.97d1692abbdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901#discussion_r4376925560
X-GitHub-Login: saschagrunert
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

The custom network uses `--interface-name custom`, so it only checks the explicit `dns.interfaces` entry. The wildcard is only covered by `podman0`. Could we add an auto-named network too? That's the compose case.
```suggestion
            node.succeed("podman rm webserver")

        with subtest(f"aardvark-dns on node {node.name} in an auto-named network"):
            node.succeed("podman network create auto")
            node.succeed(
                "podman run -d --network=auto --name=webserver -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -w ${pkgs.writeTextDir "index.html" "<h1>Testing</h1>"} scratchimg ${pkgs.python3}/bin/python -m http.server 8000"
            )
            node.succeed("ip link show podman1")
            node.wait_until_succeeds(
                "podman run --rm --network=auto --name=client -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg ${pkgs.curl}/bin/curl http://webserver:8000 | grep Testing"
            )
            node.succeed("podman stop webserver")
            node.succeed("podman rm webserver")
```
This passes on all three backends locally. With the wildcard removed (`dns.interfaces = lib.mkForce [ "podman0" ]`) it fails on iptables and nftables with `Could not resolve host: webserver`, while the server stays reachable by IP.
