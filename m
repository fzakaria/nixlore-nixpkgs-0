From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Fri, 09 Oct 2026 20:16:49 +0000
Message-ID: <543078.rc4234195535@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4234195535
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1667,6 +1671,35 @@ def check_x(_last_try: bool) -> bool:
> [...]
> +        with tempfile.TemporaryDirectory(dir=self.shared_dir) as shared_td:
> +            shared_path = Path(shared_td)
> +            xwd_path = shared_path / "screen.xwd"
> +            ppm_path = shared_path / "screen.ppm"
> +            machine_xwd_path = Path("/tmp/shared") / shared_path.name / xwd_path.name
> +
> +            self.succeed(
> +                make_command(

Unrelated: how does this differ from `shlex.join`? 🤔
