From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Mon, 17 Aug 2026 13:20:14 +0000
Message-ID: <551321.rc3796700187@nixpkgs.nixlore.dev>
In-Reply-To: <551321.rc3792212381@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev> <551321.rc3792212381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3796700187
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1220,60 +1228,100 @@ def screenshot(self, filename: str) -> None:
> [...]
> +        timeout_seconds = None if timeout is None else as_seconds(timeout)
> +        start_time = time.monotonic()
>          with self._managed_screenshot() as screenshot_path:
> -            return perform_ocr_on_screenshot(screenshot_path)
> +            remaining = (
> +                None
> +                if timeout_seconds is None
> +                else max(0, timeout_seconds - (time.monotonic() - start_time))

I think `<= 0` should remain valid and result in an immediate timeout, so I don't think we should remove this handling. I explained my reasoning in more detail in https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3796618849.
