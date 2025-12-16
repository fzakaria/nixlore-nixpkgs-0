From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tun2proxy: Move the library files to the lib output
Date: Tue, 16 Dec 2025 16:39:38 +0000
Message-ID: <471358.c3661437824@nixpkgs.nixlore.dev>
In-Reply-To: <471358@nixpkgs.nixlore.dev>
References: <471358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471358#issuecomment-3661437824
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The main binary is statically compiled so I guess all three can be put into the dev output.
> 
> I've never heard about this rule, could you elaborate?

I don't think there's a rule on this, but I don't know.

I created this patch because I wanted to reduce the closure size. 
First I removed `libtun2proxy.a`. Then I noticed that `libtun2proxy.so` is also not needed during runtime. 
I'm guessing someone might need them if they're going to use the c binding.
