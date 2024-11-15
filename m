From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a recursive attribute set tree flattening function
Date: Fri, 15 Nov 2024 18:02:12 +0000
Message-ID: <237776.c2479627547@nixpkgs.nixlore.dev>
In-Reply-To: <237776@nixpkgs.nixlore.dev>
References: <237776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237776#issuecomment-2479627547
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> overly precise name (concatMapAttrsRecursiveUntil)

I agree. Was trying to stick with the naming system, but that may not be necessary.


> find a way that avoids creating an intermediate list

Achievable with `concatMapAttrs`, although the implementation isn't currently free of lists, but I propose to fix that:
- https://github.com/NixOS/nix/issues/11887
- perhaps no surprise considering even https://github.com/NixOS/nix/issues/11888 is yet to be done
