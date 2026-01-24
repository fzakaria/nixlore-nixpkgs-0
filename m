From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rqbit: init service module
Date: Sat, 24 Jan 2026 13:42:30 +0000
Message-ID: <483071.rc2724169108@nixpkgs.nixlore.dev>
In-Reply-To: <483071.rc2723133707@nixpkgs.nixlore.dev>
References: <483071@nixpkgs.nixlore.dev> <483071.rc2723133707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483071#discussion_r2724169108
X-GitHub-Login: MarcelCoding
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

Yes it should. Its the same as with the peerPort. 

You or your peer needs this port to be opened. If you don't allow it in your firewall you can only exchange data with peers who allowed it in their firewall. By allowing it in your firewall you can also exchange data with peers who did not allow it in their firewall.
