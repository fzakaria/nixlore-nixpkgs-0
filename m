From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos-test-driver: use info/error/debug log feature more"
Date: Mon, 20 Apr 2026 20:47:14 +0000
Message-ID: <511866.rc3113575283@nixpkgs.nixlore.dev>
In-Reply-To: <511866.patch.2b7e56577c32@nixpkgs.nixlore.dev>
References: <511866@nixpkgs.nixlore.dev> <511866.patch.2b7e56577c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511866#discussion_r3113575283
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1061,8 +1073,8 @@ def shell_ready(timeout_secs: int) -> bool:
>  
>              toc = time.time()
>  
> -            self.log("connected to guest root shell")
> -            self.log(f"(connecting took {toc - tic:.2f} seconds)")
> +            self.debug("connected to guest root shell")

weak preference to have this (not the one after) to also be `info`: I've seen several cases of failures to connect to the backdoor service both at work and also in nixpkgs which usually only happens when the builder was under pressure (cc @WilliButz who looked into this further I think).

My point is, I wonder if having this (not the line after) logged as info might be valuable since this only happens very rarely and usually in CI, so no place where you explicitly turn on debug.
