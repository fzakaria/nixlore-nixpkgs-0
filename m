From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonar/radarr: fix darwin sandbox build
Date: Fri, 20 Feb 2026 17:58:31 +0000
Message-ID: <491217.c3936323477@nixpkgs.nixlore.dev>
In-Reply-To: <491217@nixpkgs.nixlore.dev>
References: <491217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491217#issuecomment-3936323477
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps you could find out more about what it's doing with tcpdump?

> I'm curious if you see it trying to hit ::ffff:127.0.0.1 or something like that. Maybe it would consider that a remote address?

I had a quick look with Instruments, Apple's GUI wrapper for dtrace, and I'm not seeing any network connections made. But if the sandbox blocks connections before they're made, that's not surprising, and I also wouldn't expect tcpdump to provide any insights. Couldn't figure out how to get more verbose logging out of the sandbox either, to see which host it's not allowed to connect to. :-/
