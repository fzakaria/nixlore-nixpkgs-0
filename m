From: "rugk" <rugk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyaes: raise on default IV
Date: Thu, 26 Feb 2026 16:16:32 +0000
Message-ID: <491877.c3967647257@nixpkgs.nixlore.dev>
In-Reply-To: <491877@nixpkgs.nixlore.dev>
References: <491877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491877#issuecomment-3967647257
X-GitHub-Login: rugk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  But using a default IV can also be safe if you don't reuse it.

That's a joke is not it? [To hardcode cryptographic values that should be random](https://www.explainxkcd.com/wiki/index.php/424:_Security_Holes) (or not-reused) was never a good idea. Even if nix would provide a different "default IV" that obviously will be reused by different consumers. 

The proper solution indeed is:
> the best thing we can do is provide a patch that raises instead of using a default IV.

Just make technicaly sure, consumers **can never** actually reuse it.
