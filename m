From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spflashtool: init at x.2228
Date: Mon, 19 Oct 2026 23:14:55 +0000
Message-ID: <575466.c6279435616@nixpkgs.nixlore.dev>
In-Reply-To: <575466@nixpkgs.nixlore.dev>
References: <575466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575466#issuecomment-6279435616
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe theme-fixes is an overkill.
> 
> yes, kinda
> 
> my first question: why do we need both major versions? Can we just drop one?

spft5 uses xflash protocol with scatter files (legacy devices), while spft6 uses XML protocol (newer ones). Since I use both tools on my job I decided to package both. So we can't use spft6 for older devices (2016~2022) at all.

So, you suggest removing theme-fixing patches? (but then all themes except maybe 'fusion' will be broken, on dark themes its even unusable)

As for BROM connection fix, is LD_PRELOAD hook better than binary patching? (im not sure because of potential interference with possible external LD_PRELOAD hooks like fakeroot)
