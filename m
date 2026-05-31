From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Sun, 31 May 2026 18:17:55 +0000
Message-ID: <526068.c4587626323@nixpkgs.nixlore.dev>
In-Reply-To: <526068@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#issuecomment-4587626323
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, I tried something else: whenever handling an attrs (whether it be the 'root' attrs or an attrs in a list), print all 'primitive' values before descending into other non-primitive values. Lists that are `all isString` are also considered a primitive value here.

I think this achieves the same as adding an extra argument to the `formatKeyValue` and is hopefully a little bit more readable.
