From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Fri, 16 Jan 2026 15:52:30 +0000
Message-ID: <470248.rc2699050582@nixpkgs.nixlore.dev>
In-Reply-To: <470248.rc2675456412@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.rc2675456412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2699050582
X-GitHub-Login: kmein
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

@arianvp: The use case of `--network-zone=` seems to be to have multiple containers connect to one shared bridge. But since this argument can only be passed once to `systemd-nspawn`, we cannot connect to _multiple shared bridges_ (zones) per container.

I think @jfly is right in that one would have to modify systemd to have it take care of potentially multiple VLANs per container.
