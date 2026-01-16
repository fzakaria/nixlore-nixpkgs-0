From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Fri, 16 Jan 2026 12:03:20 +0000
Message-ID: <470248.rc2698265579@nixpkgs.nixlore.dev>
In-Reply-To: <470248.rc2675456412@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.rc2675456412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2698265579
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
> @@ -0,0 +1,250 @@
> [...]
> +                child_intf_count = len(list((bridge_path / "brif").iterdir()))
> +                if child_intf_count == 0:
> +                    logger.info("deleting bridge %s", bridge_name)
> +                    run_ip("link", "delete", bridge_name)
> +
> +
> +@contextlib.contextmanager
> +def mk_veth(

As in; this will automatically create a bridge and add the container to it.  That seems to be exactly what the current code is also doing no?  The current code isn't really using VLANs either. it's creating a bridge per vlan
