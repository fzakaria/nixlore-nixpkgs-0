From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sat, 10 Oct 2026 02:38:47 +0000
Message-ID: <543078.rc4236072751@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc4234358292@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc4234358292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4236072751
X-GitHub-Login: booxter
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

Agreed but I'd rather see it done elsewhere. There are more hits in-tree already.

```
>  git grep '/tmp/shared' | wc -l
35
```
