From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reaction: 2.2.1 -> 2.3.0; reaction-plugins: init
Date: Fri, 20 Feb 2026 12:22:59 +0000
Message-ID: <490062.rc2832954958@nixpkgs.nixlore.dev>
In-Reply-To: <490062.rc2831565427@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev> <490062.rc2831565427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062#discussion_r2832954958
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/reaction/plugins.nix b/nixos/tests/reaction/plugins.nix
> @@ -0,0 +1,104 @@
> [...]
> +      settings = (import ./settings.nix args) // {
> +        # In the qemu vm `run0 ls` as root prints nothing, so we can't use it
> +        # see https://reaction.ppom.me/reference.html#systemd
> +        plugins.ipset.systemd = false;
> +        plugins.virtual.systemd = false;
> +      };
> +      # NOTE: plugins cannot run without root
> +      runAsRoot = true;

Yes, but systemd support should be disabled in that case.
Maybe `systemd` should default to `runAsRoot`. 
And for the `ipset` plugin to work, it needs the capabilities listed in its default systemd_options, so they should be given to the whole reaction unit instead (not tested, but I think capabilities can be added with the `AmbientCapabilities=['CAP_NET_ADMIN', 'CAP_PERFMON']` systemd directive. `CapabilityBoundingSet` is made to remove capabilities and reaction defaults it to `[]`, that's why capabilities are added with a `~`).
