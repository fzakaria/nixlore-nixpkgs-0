From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Mon, 22 Dec 2025 12:28:12 +0000
Message-ID: <470248.rc2639722783@nixpkgs.nixlore.dev>
In-Reply-To: <470248.patch.1e3c78f75d1c@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.patch.1e3c78f75d1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2639722783
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
> @@ -0,0 +1,206 @@
> [...]
> +) -> None:
> +    logging.basicConfig(
> +        format=f"nixos-nspawn({container_name}): %(message)s",
> +        level=logging.WARNING,
> +    )
> +
> +    assert os.geteuid() == 0, (
> +        f"systemd-nspawn requires root to work. You are {os.geteuid()}"

IIRC with systemd-nsresourced and systemd-mountfsd it should be possible to start nspawn containers as an unprivileged users. I haven't taken a deep look yet, so I'm not sure if all of our networking use-case is covered but that, but I figured I might ask anyways: is this something you're aware of / planning to look into?

It'd be kinda nice to still be able to run tests interactively as a normal user.
