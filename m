From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Wed, 09 Sep 2026 19:57:06 +0000
Message-ID: <543078.rc3972467085@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r3972467085
X-GitHub-Login: jfly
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

I don't understand why this implementation puts the tempdir in the shared_dir, but the [QEMU implementation does not](https://github.com/NixOS/nixpkgs/blob/b6b9d9b260b80e6e7540e5166ba0c7a6a2c75fe3/nixos/lib/test-driver/src/test_driver/machine/__init__.py#L1195). If this is intentional, it should at least get a comment. If it's not intentional, then I think we should remove the `dir=...` parameter.
