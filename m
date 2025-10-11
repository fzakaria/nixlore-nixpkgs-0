From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] various: replace `types.str` -> `types.path`
Date: Sat, 11 Oct 2025 22:25:41 +0000
Message-ID: <450933.c3393702753@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933#issuecomment-3393702753
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't this happen with types.str as well, unless you discard context somewhere else?

How comes string context into play here?
The point is that you can do `foo.bar = /etc/foo/bar;` and if that path actually exists on the machine and the code holds the value wrong, `/etc/foo/bar` will be turned into a world-readable store-path with the secret value.
