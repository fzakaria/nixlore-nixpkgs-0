From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kmymoney
Date: Fri, 20 Nov 2026 01:08:15 +0000
Message-ID: <590671.c7027171943@nixpkgs.nixlore.dev>
In-Reply-To: <590671@nixpkgs.nixlore.dev>
References: <590671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590671#issuecomment-7027171943
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, I wasn't yet aware of that. Should we make KMyMoney upstream aware of that?

Probably not needed, kmymoney itself is fine. the issue is woob still importing python-jose in the bouygues and caissedepargne modules, master included, so woob upstream is the one affected.

> Does KMyMoney use those bank modules?

Partly. the woob plugin lists whatever woob backend the user configured that has CapBank, so there's no fixed list. caissedepargne is a bank module, so it can be used from kmymoney. bouygues has no CapBank, so it's ignored. i can't test the real login flow though, it needs an account.

> The repo doesn't look idle, though: https://gitlab.com/woob/woob/activity
> 
> Maybe woob upstream just don't cut releases very often?

Totally right, i only looked at the date of the last release and went off that. master still imports python-jose in the bouygues and caissedepargne modules though, so the swap is still needed here.
