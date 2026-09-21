From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/systemd-shutdown: Test pre-exitrd shutdown scripts
Date: Mon, 21 Sep 2026 10:40:57 +0000
Message-ID: <565136.rc4061348979@nixpkgs.nixlore.dev>
In-Reply-To: <565136.patch.5931105883d8@nixpkgs.nixlore.dev>
References: <565136@nixpkgs.nixlore.dev> <565136.patch.5931105883d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565136#discussion_r4061348979
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1061,7 +1061,7 @@ def console_interact(self) -> None:
>                  break
>              self.send_console(char.decode())
>  
> -    def wait_for_shutdown(self) -> None:
> +    def wait_for_shutdown(self, timeout: Duration | None = None) -> None:

This should be `datetime.timedelta`, the Duration-type is for backwards-compatibility, but I just wouldn't allow bare ints for newly introduced APIs.
