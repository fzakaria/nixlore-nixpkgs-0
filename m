From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: throttled: ModuleNotFoundError: No module named 'dbus_next'
Date: Tue, 07 Jul 2026 20:08:59 +0000
Message-ID: <539365.c4908206337@nixpkgs.nixlore.dev>
In-Reply-To: <539365@nixpkgs.nixlore.dev>
References: <539365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539365#issuecomment-4908206337
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see, bad timing I guess. I assume https://github.com/NixOS/nixpkgs/pull/538768 fixes this but I'll leave this open until the next update to nixos-unstable when I can confirm that to be the case.

Also, I noticed that `mainProgram` isn't set; it's probably worth fixing that to correctly point at `throttled.py` the next time it's updated.

I was going to suggest adding `throttled.py --help` to `preCheck`, but it turns out that even with the missing dependency that subcommand succeeds, and since it depends on specific hardware I guess there's not really a good way to make a VM test for it.
