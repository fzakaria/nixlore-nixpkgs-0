From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Mon, 23 Feb 2026 19:21:04 +0000
Message-ID: <476455.c3946814028@nixpkgs.nixlore.dev>
In-Reply-To: <476455@nixpkgs.nixlore.dev>
References: <476455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455#issuecomment-3946814028
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What'll be the policy around dropping old pinned versions? IIUC 0.12.2 isn't currently available so should it really be pinned? And is 0.11.1 still needed?

Since tracy doesn't have backward or forward compatibility for its UI version (a program compiled with the tracy 0.12.2 SDK can't be profiled with the 0.13.1 UI), keeping multiple versions isn't really for nixpkgs internal use, but for use in downstream projects like bevy or hobby projects that are not in nixpkgs.

I think a safe policy for keeping older versions of tracy, but not keeping everything would be to only package the last 3 major releases and dropping the oldest ones as new major versions are released, with the newest version of tracy being the default when just invoking `tracy`.

Given that major tracy releases seem to happen about once a year, I think this would be a good enough compromise between having old versions for compatibility with older SDKs (so you can still profile older projects that have not updated tracy yet) and not having anything irrelevant in nixpkgs.

What do you think @davidkern and @nagisa?
