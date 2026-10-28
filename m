From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.7.12 -> 2.8.0
Date: Wed, 28 Oct 2026 14:22:53 +0000
Message-ID: <577117.rc4401750953@nixpkgs.nixlore.dev>
In-Reply-To: <577117.patch.a3c381642667@nixpkgs.nixlore.dev>
References: <577117@nixpkgs.nixlore.dev> <577117.patch.a3c381642667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577117#discussion_r4401750953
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

10 seconds could be too short for a less powerful machine, and would add extra runtime unnecessarily for a fast machine, so I'd recommend using `wait_for_text`.
