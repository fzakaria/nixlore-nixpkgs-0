From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reaction: 2.2.1 -> 2.3.0; reaction-plugins: init
Date: Mon, 23 Feb 2026 15:52:46 +0000
Message-ID: <490062.rc2841623865@nixpkgs.nixlore.dev>
In-Reply-To: <490062.rc2831565427@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev> <490062.rc2831565427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062#discussion_r2841623865
X-GitHub-Login: phanirithvij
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

I am defaulting systemd to runAsRoot.

So I documented for when runAsRoot is false, then the reaction service config needs those capabilities, also testing this in the plugins nixos test.

I found that `CAP_PERFMON` wasn't needed but `CAP_NET_RAW` was required. please let me know if this looks good.
