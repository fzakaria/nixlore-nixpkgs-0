From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: fall back to tesseract OCR mode 12
Date: Mon, 12 Oct 2026 03:13:57 +0000
Message-ID: <573053.rc4244394145@nixpkgs.nixlore.dev>
In-Reply-To: <573053.patch.3c45907f0676@nixpkgs.nixlore.dev>
References: <573053@nixpkgs.nixlore.dev> <573053.patch.3c45907f0676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573053#discussion_r4244394145
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/ocr.py b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
> @@ -37,18 +55,28 @@ def perform_ocr_variants_on_screenshot(
> [...]
>  
>              future_results.append(e.submit(tesseract_processed, False))
>              future_results.append(e.submit(tesseract_processed, True))
> -        return [future.result() for future in future_results]
> +        results = [future.result() for future in future_results]
> +        yield [text for _, text in results]
> +
> +        fallback_results = [e.submit(_run_tesseract, image, 12) for image, _ in results]

It's a bit un-DRY but refactoring the function to iterate over a 2-item list seemed premature. If we add more modes to the list, we may reconsider refactoring then.
