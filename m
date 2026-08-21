From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Fri, 21 Aug 2026 17:43:09 +0000
Message-ID: <551321.rc3832409838@nixpkgs.nixlore.dev>
In-Reply-To: <551321.rc3792248562@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev> <551321.rc3792248562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3832409838
X-GitHub-Login: Ma27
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

Sounds good to me.
