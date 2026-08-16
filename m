From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Sun, 16 Aug 2026 16:19:10 +0000
Message-ID: <551321.rc3792204063@nixpkgs.nixlore.dev>
In-Reply-To: <551321.patch.a940ebb9f51a@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev> <551321.patch.a940ebb9f51a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3792204063
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -550,7 +554,7 @@ def wait_until_fails(
>          _warn_if_numeric_duration(timeout, "wait_until_fails")
>          output = ""
>  
> -        def check_failure(_last_try: bool) -> bool:
> +        def check_failure(_timeout: float | None) -> bool:

Isn't it more correct to use the timeout specified here then?

I.e. the window gets shorter once retries are being exhausted. OTOH that's a major breaking change.
@tfc @kmein thoughts?
