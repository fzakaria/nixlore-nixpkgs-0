From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Mon, 05 Jan 2026 09:11:45 +0000
Message-ID: <470248.rc2660778241@nixpkgs.nixlore.dev>
In-Reply-To: <470248.rc2639722783@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.rc2639722783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2660778241
X-GitHub-Login: jfly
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

I'm not familiar with those tools, thanks for the pointers! I agree it would be nice to be able to run tests interactively as a normal user. My goal was to get the containers running in the build sandbox, though, where neither `systemd-nsresourced` nor `systemd-mountfsd` exist (maybe they're straightforward to run in the build sandbox, maybe not). I'd be inclined to leave this as is, and treat this as room for future improvement. What do you think?
