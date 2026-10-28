From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.7.12 -> 2.8.0
Date: Wed, 28 Oct 2026 15:46:44 +0000
Message-ID: <577117.rc4402769330@nixpkgs.nixlore.dev>
In-Reply-To: <577117.rc4401750953@nixpkgs.nixlore.dev>
References: <577117@nixpkgs.nixlore.dev> <577117.rc4401750953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577117#discussion_r4402769330
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/keepassxc.nix b/nixos/tests/keepassxc.nix
> @@ -88,6 +89,7 @@
>            machine.send_key("ret")
>  
>            # Database is unlocked (doesn't have "[Locked]" in the title anymore)
> -          machine.wait_for_text("foo.kdbx - KeePassXC")
> +          machine.sleep(10)
> +          machine.screenshot("KeePassXCUnlocked")

Sorry, I missed that those were related. [I've also had problems with `send_key`+`wait_for_text`](https://gitlab.com/engmark/root/-/commit/d0a184a3bfb9d7206322aa558c3eaacd9b68ffe8), and gave up on it after a while.
