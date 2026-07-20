From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Mon, 20 Jul 2026 01:52:21 +0000
Message-ID: <543078.rc3611704935@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc3607467902@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc3607467902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r3611704935
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -528,6 +528,127 @@ def check_file(_last_try: bool) -> bool:
>          with self.nested(f"waiting for file '{filename}'"):
>              retry(check_file, timeout)
>  
> +    def wait_for_x(self, timeout: int = 900) -> None:

Meh, this seems not safe to do without extensive testing: at least i3wm scenario fails if the new base implementation is used (looks like a bug in the test itself but I'm not ready to analyze and potentially fix up to 100+ test scenarios in this PR).
