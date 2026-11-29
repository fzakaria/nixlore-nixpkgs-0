From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: start each nspawn container in its own cgroup
Date: Sun, 29 Nov 2026 21:38:24 +0000
Message-ID: <595168.rc4733290233@nixpkgs.nixlore.dev>
In-Reply-To: <595168.r6104907227@nixpkgs.nixlore.dev>
References: <595168@nixpkgs.nixlore.dev> <595168.r6104907227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595168#discussion_r4733290233
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -2157,6 +2155,40 @@ def _stream_journal(self) -> None:
> [...]
> +        Return a command prefix to start `systemd-nspawn` in a separate cgroup.
> +
> +        This prevents stoping the unit from awaiting the other containers'
> +        processes until timeout. On error, return an empty prefix.
> +        """
> +        try:
> +            with open("/proc/self/cgroup") as f:
> +                own = next(line[3:].strip() for line in f if line.startswith("0::"))

AFAIU with cgroupv2 every line has 0:: as prefix.
Other lines are for non-unified hierarchies, i.e. cgroupv1. IIRC systemd dropped support for this a while ago, so I'm wondering if we're trying to support something that doesn't work on recent systems anyways.

That being said, you proved yourself that the current behavior is wrong so if we conclude that we should gracefully deal with this, we should at least warn.
