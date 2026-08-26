From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird: init combined server module
Date: Wed, 26 Aug 2026 15:00:29 +0000
Message-ID: <556734.rc3864085994@nixpkgs.nixlore.dev>
In-Reply-To: <556734.rc3863459177@nixpkgs.nixlore.dev>
References: <556734@nixpkgs.nixlore.dev> <556734.rc3863459177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556734#discussion_r3864085994
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/combined.nix b/nixos/modules/services/networking/netbird/combined.nix
> @@ -0,0 +1,211 @@
> [...]
> +
> +    environmentFiles = lib.mkOption {
> +      type = lib.types.listOf lib.types.path;
> +      description = "Environment files";
> +      default = [ ];
> +    };
> +
> +    openSTUNPorts = lib.mkEnableOption "Open firewall ports for STUN";

Yeah, we could expand this some. In my case, using traefik as a proxy, I only needed 3478. With my current config (e.g. the example) I'm not seeing all of the ports you listed being listened on.

```
udp   UNCONN 0      0                                                       *:3478                   *:*    users:(("netbird-server",pid=8175,fd=3))
tcp   LISTEN 0      128                                                     *:33073                  *:*    users:(("netbird-server",pid=8175,fd=11))
tcp   LISTEN 0      128                                                     *:8011                   *:*    users:(("netbird-server",pid=8175,fd=12))
tcp   LISTEN 0      128                                                     *:9000                   *:*    users:(("netbird-server",pid=8175,fd=13))
tcp   LISTEN 0      128                                                     *:9090                   *:*    users:(("netbird-server",pid=8175,fd=14))
mptcp LISTEN 0      128                                                     *:33073                  *:*    users:(("netbird-server",pid=8175,fd=11))
mptcp LISTEN 0      128                                                     *:8011                   *:*    users:(("netbird-server",pid=8175,fd=12))
mptcp LISTEN 0      128                                                     *:9000                   *:*    users:(("netbird-server",pid=8175,fd=13))
mptcp LISTEN 0      128                                                     *:9090                   *:*    users:(("netbird-server",pid=8175,fd=14))
```
