From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: isolate and clean containers with cgroup v2
Date: Mon, 07 Dec 2026 20:52:12 +0000
Message-ID: <595905.rc4831865741@nixpkgs.nixlore.dev>
In-Reply-To: <595905.patch.235c79f51580@nixpkgs.nixlore.dev>
References: <595905@nixpkgs.nixlore.dev> <595905.patch.235c79f51580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595905#discussion_r4831865741
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
> @@ -30,8 +31,81 @@ def run_ip(*args: str) -> None:
> [...]
> +    events_file = cgroup / "cgroup.events"
> +    deadline = time.monotonic() + 5
> +    while time.monotonic() < deadline:
> +        try:
> +            if "populated 0" in events_file.read_text("utf-8"):
> +                break
> +        except FileNotFoundError:
> +            return

While this shouldn't happen, I wonder if we should make sure the cgroup dir is actually cleaned here.
