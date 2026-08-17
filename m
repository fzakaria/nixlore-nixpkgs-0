From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Mon, 17 Aug 2026 13:09:41 +0000
Message-ID: <551321.rc3796623666@nixpkgs.nixlore.dev>
In-Reply-To: <551321.rc3792248562@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev> <551321.rc3792248562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3796623666
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/ocr.py b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
> @@ -57,26 +109,34 @@ def _run_tesseract(image: Path) -> str:
> [...]
> +                "--psm",
> +                "11",
> +            ],
> +            capture_output=True,
> +            timeout=timeout,
> +        )
> +    except subprocess.TimeoutExpired:
> +        return ""

Yes, I agree that `""` conflates no text with error. We could return `None` for a timed-out OCR operation instead, so that `str` means a completed result and `None` means no result because of the timeout.
