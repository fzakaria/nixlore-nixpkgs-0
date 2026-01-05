From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Mon, 05 Jan 2026 15:44:24 +0000
Message-ID: <470248.rc2661942564@nixpkgs.nixlore.dev>
In-Reply-To: <470248.rc2639722783@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.rc2639722783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2661942564
X-GitHub-Login: kmein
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

I'm also in favour of treating this as room for future improvement and continue once `systemd-nsresourced` and `systemd-mountfsd` are available on NixOS (PR https://github.com/NixOS/nixpkgs/pull/404864).

I agree that ideally one should be able to run those containers as an unprivileged user, but I don't think support for this _avant-garde_ usage of `systemd-nspawn` needs to block this PR.
