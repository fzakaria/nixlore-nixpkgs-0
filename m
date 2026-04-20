From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos-test-driver: use info/error/debug log feature more"
Date: Mon, 20 Apr 2026 20:44:59 +0000
Message-ID: <511866.rc3113562716@nixpkgs.nixlore.dev>
In-Reply-To: <511866.patch.2b7e56577c32@nixpkgs.nixlore.dev>
References: <511866@nixpkgs.nixlore.dev> <511866.patch.2b7e56577c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511866#discussion_r3113562716
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -855,7 +867,7 @@ def wait_until_tty_matches(self, tty: str, regexp: str, timeout: int = 900) -> N
>          def tty_matches(last_try: bool) -> bool:
>              text = self.get_tty_text(tty)
>              if last_try:
> -                self.log(
> +                self.debug(
>                      f"Last chance to match /{regexp}/ on TTY{tty}, "

I'd propose `info` here: this shouldn't bother users anyways since this only happens on invalid tests and is actually quite valuable IMHO to find out what's wrong when debugging failures.
