From: "sectore" <sectore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vhs: recording failed (ttyd: navigation failed)
Date: Thu, 18 Jun 2026 07:43:54 +0000
Message-ID: <532638.c4739338056@nixpkgs.nixlore.dev>
In-Reply-To: <532638@nixpkgs.nixlore.dev>
References: <532638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532638#issuecomment-4739338056
X-GitHub-Login: sectore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just done a `git bisect` like search, but for `nixpkgs` by pinning it to my [flake.nix](https://github.com/sectore/timr-tui/blob/main/flake.nix) I mentioned above. 

Following commit breaks something: [libwebsockets: 4.4.1 -> 4.4.5](https://github.com/NixOS/nixpkgs/commit/2e8f6f5eab0e64ad837a3cfcad4bff4599ffb5f9) . It seems it breaks `ttyd` for some reason.

Everything else before works fine.

You can double check by pinning to [a previous commit](https://github.com/NixOS/nixpkgs/commit/7f1c78be632c): `nixpkgs.url = "github:NixOS/nixpkgs/7f1c78be632c";` , which still works. 

> i feels like this is related to libwebsocket bump 2e8f6f5eab0e, but im not entirely sure.

@MiniHarinn It seems you are right _(just saw your message afterwards...)_
