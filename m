From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sat, 10 Oct 2026 02:19:32 +0000
Message-ID: <543078.rc4236003795@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc4234457368@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc4234457368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4236003795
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
> +    def __enter__(self) -> Self:
> +        self.process = subprocess.Popen(
> +            [str(self.executable), str(self.socket_path)],
> +            start_new_session=True,

It guarantees that the driver is the one that will deliver the termination signals to the viewer, not the terminal session that runs the viewer.

I will add a comment.
