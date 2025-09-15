From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: Reverse order of allowed address families
Date: Mon, 15 Sep 2025 19:17:00 +0000
Message-ID: <441983.r3225959344@nixpkgs.nixlore.dev>
In-Reply-To: <441983@nixpkgs.nixlore.dev>
References: <441983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441983#pullrequestreview-3225959344
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking through usages of `socket()` in https://github.com/umurmur/umurmur/blob/15b76cb35d4da38a685a80d7bb2bbf09d2dd19bf/src/server.c#L34, indeed only INET/INET6 is being used. However, if murmur ever introduces support for unix sockets (which i came to prefer over ip/port sockets...), then `AF_UNIX` will need an explicit allow here.

I did *not* check whether unix sockets may be used by murmurs dependencies. I can read code, but i can't read code of all dependencies and i do not know how to properly test murmur.

Other than unix sockets being (implicitly) blacklisted too now, this should be the same as before.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
