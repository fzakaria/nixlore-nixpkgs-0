From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Thu, 11 Dec 2025 21:15:38 +0000
Message-ID: <469788.rc2612099053@nixpkgs.nixlore.dev>
In-Reply-To: <469788.rc2610512781@nixpkgs.nixlore.dev>
References: <469788@nixpkgs.nixlore.dev> <469788.rc2610512781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469788#discussion_r2612099053
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/multi-node.nix b/nixos/tests/rancher/multi-node.nix
> @@ -0,0 +1,253 @@
> [...]
> +
> +        servers = [server, server2]
> +        for m in servers:
> +            m.wait_for_unit("${serviceName}")
> +
> +        # wait for the agent to show up
> +        server.wait_until_succeeds("kubectl get node agent")
> +        server.succeed("kubectl get node >&2")

Yep, thanks
