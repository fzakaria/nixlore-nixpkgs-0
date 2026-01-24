From: "CodedNil" <CodedNil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rqbit: init service module
Date: Sat, 24 Jan 2026 10:40:36 +0000
Message-ID: <483071.rc2724028123@nixpkgs.nixlore.dev>
In-Reply-To: <483071.rc2723133707@nixpkgs.nixlore.dev>
References: <483071@nixpkgs.nixlore.dev> <483071.rc2723133707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483071#discussion_r2724028123
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rqbit.nix b/nixos/tests/rqbit.nix
> @@ -0,0 +1,31 @@
> [...]
> +      maintainers = with pkgs.lib.maintainers; [ CodedNil ];
> +    };
> +
> +    nodes.machine =
> +      { pkgs, ... }:
> +      {
> +        services.rqbit = {
> +          inherit port;

I've added opening the peerPort, it also opens UDP for that which seems to be needed for some of the modern protocols like DHT but I'm not certain if the firewall needs opening for it.
