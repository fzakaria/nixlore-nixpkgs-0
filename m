From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.jcef: fix missing cef_server
Date: Wed, 17 Dec 2025 07:35:05 +0000
Message-ID: <470840.c3664053805@nixpkgs.nixlore.dev>
In-Reply-To: <470840@nixpkgs.nixlore.dev>
References: <470840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470840#issuecomment-3664053805
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pokon548* Could you please check the animeko changes?

Thanks for your PR! Tested on my laptop, works fine for me.

> The simplest fix is to just add missing dependencies. However, I'm wondering if we can filter `cef_server` out since it is already patched.

Packaging `animeko` requires to dynamically build arbitrary binaries from upstream. Currently, I am using `autoPatchelfHook` to workaround that issue, but `autoPatchelfHook` does not provide a sort of `filter` mechanism to just filter out one output. For now, adding missing dependences may be a better choice for me.
