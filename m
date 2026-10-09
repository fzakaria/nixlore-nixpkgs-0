From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Fri, 09 Oct 2026 20:52:45 +0000
Message-ID: <543078.rc4234457368@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4234457368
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
> +    def __enter__(self) -> Self:
> +        self.process = subprocess.Popen(
> +            [str(self.executable), str(self.socket_path)],
> +            start_new_session=True,

Why do we run this in a new session?
