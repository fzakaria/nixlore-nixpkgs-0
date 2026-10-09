From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Fri, 09 Oct 2026 20:44:17 +0000
Message-ID: <543078.rc4234394635@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4234394635
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py b/nixos/lib/test-driver/src/test_driver/machine/nspawn_display.py
> @@ -0,0 +1,200 @@
> [...]
> +        self.stop_event = stop_event
> +
> +    def _command(self) -> list[str]:
> +        container_socket = Path("/tmp/shared") / self.socket_path.relative_to(
> +            self.machine.shared_dir
> +        )
> +        return [
> +            str(self.executable),

Are we invoking `x11vnc` here? It's really hard to tell: I have to traverse all the way up through the Python layers to `nixos/lib/testing/interactive.nix` to figure this out.

I think a better name than `self.executable` would be really nice. Could we just call it what it is? `self.x11vnc_executable`?
