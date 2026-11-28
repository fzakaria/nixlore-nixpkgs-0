From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot
Date: Sat, 28 Nov 2026 18:33:35 +0000
Message-ID: <578910.c7243882297@nixpkgs.nixlore.dev>
In-Reply-To: <578910@nixpkgs.nixlore.dev>
References: <578910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578910#issuecomment-7243882297
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I just ran into this issue when I upgraded to 26.11. I had `lockdown=integrity` in `boot.kernelParams`, which didn't do anything on 26.05 (kernel lockdown is disabled in 26.05's kconfig afaik) but on 26.11 this became active and when autofs4 failed the integrity check the boot got stuck. Disabling integrity again fixed it for now.

EDIT: Sorry, correction. Only autofs4 was listed in the syslog, but no module is actually passing the integrity check (check `/sys/module/*/taint`)
