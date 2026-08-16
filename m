From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Sun, 16 Aug 2026 16:23:19 +0000
Message-ID: <551321.rc3792212381@nixpkgs.nixlore.dev>
In-Reply-To: <551321.patch.a940ebb9f51a@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev> <551321.patch.a940ebb9f51a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3792212381
X-GitHub-Login: Ma27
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

Rejecting <=0 in `retry()` should also allow us to not need special handling here I think.
