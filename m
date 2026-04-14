From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: import attrsets with `.outPath` as paths
Date: Tue, 14 Apr 2026 06:09:42 +0000
Message-ID: <509749.c4241633653@nixpkgs.nixlore.dev>
In-Reply-To: <509749@nixpkgs.nixlore.dev>
References: <509749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509749#issuecomment-4241633653
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I had initially only implemented `outPath` but someone I was discussing this with later remarked that `__toString` had much the same behaviour, so I was inclined to also support it, though I had guessed that might be more controversial and I didn't feel strongly about it either way.

I do agree that it seems somewhat weird to have `__toString` return a path value when `outPath` is right there and "meant for that"; I also didn't think about the option case. I don't think the value of adding this support is worth the weirdness and worst error messages, so I've reverted these changes back to only `outPath`.
