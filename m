From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Fri, 09 Oct 2026 20:39:10 +0000
Message-ID: <543078.rc4234358292@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4234358292
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py b/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
> @@ -0,0 +1,200 @@
> [...]
> +        self.executable = executable
> +        self.socket_path = socket_path
> +        self.stop_event = stop_event
> +
> +    def _command(self) -> list[str]:
> +        container_socket = Path("/tmp/shared") / self.socket_path.relative_to(
> +            self.machine.shared_dir
> +        )

Not a blocker: IIRC, this is not the first time you've had to hardcode `/tmp/shared` in this PR. It feels like this would ideally be accessible via some helper function/attribute on the `machine` class. For example, deprecate the ambiguous `machine.shared_dir` and introduce new `machine.shared_dir_host_side` and `machine.shared_dir_guest_side` attrs.
