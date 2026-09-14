From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Mon, 14 Sep 2026 04:09:40 +0000
Message-ID: <543078.rc4002146046@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc3972467085@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc3972467085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4002146046
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1663,6 +1667,33 @@ def check_x(_last_try: bool) -> bool:
>          with self.nested("waiting for the X11 server"):
>              retry(check_x, as_timedelta(timeout))
>  
> +    @contextmanager
> +    def _managed_screenshot(self) -> Generator[Path]:
> +        with tempfile.TemporaryDirectory(dir=self.shared_dir) as shared_td:

Added a comment. This is necessary because we have to exfiltrate PPM through file system.
