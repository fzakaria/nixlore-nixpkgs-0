From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/continuwuity: no way to use `DynamicUser`
Date: Mon, 21 Jul 2025 04:44:50 +0000
Message-ID: <427025.c3095197807@nixpkgs.nixlore.dev>
In-Reply-To: <427025@nixpkgs.nixlore.dev>
References: <427025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427025#issuecomment-3095197807
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. That makes sense, actually. My existing system was just using a TCP port, so I never actually ran into that issue, and I wanted to use socket activation in the future (though I don't think continuwuity currently supports that?); which also bypasses any permission issues as the socket can belong to an entirely separate user than the service. For the common "create a socket path" case I can see why it is necessary to have statically controlled permissions; that way they don't need to be world readable (`a+rw` (`666`), as I spotted previously being the recommendation in that PR).

I don't think anything has fundamentally changed. But at least I understand now why it was like this. Now, I'm curious though, how come this was never an issue for the `martrix-conduwuit` module? Did the authors just not use Unix sockets, or did they make them with `a+rw` permissions?
