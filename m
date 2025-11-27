From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oink: fix eval
Date: Thu, 27 Nov 2025 08:55:13 +0000
Message-ID: <465502.c3584799552@nixpkgs.nixlore.dev>
In-Reply-To: <465502@nixpkgs.nixlore.dev>
References: <465502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465502#issuecomment-3584799552
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding is that there is some place in cfg.settings where apiKey and secretApiKey are still set and afterwards you are now removing them. As such, this is highly likely not the solution that committers would want to see.
>
> It's the equivalent of building a space ship in which somewhere at the beginning of the process someone orders to paint the space ship white and near the end it's sandblasted again. Sure, the space ship might fly, but you just did useless work.

Your understanding is incorrect, and keep the personal insults to yourself.
I don't know if we even have a moderation team anymore, but... @NixOS/moderation (this "user" is more or less trolling across multiple issues across the repo - I didn't check any PRs recently.)

(And I used to be a committer myself, committers are not a monolith.)

I explained the reasoning in the linked issue, but I'll quote it here:

> The problem is that the module is toJSON-ing the entire settings option - and the "removed" options are part of that attrset - so it will always error.

The very act of using `mkRemovedOptionModule` will declare the option (because it effectively sets `options.<removed option>` underneath):

https://github.com/NixOS/nixpkgs/blob/0d59e0290eefe0f12512043842d7096c4070f30e/lib/modules.nix#L1590-L1599

And, thinking logically, the entire point of https://github.com/NixOS/nixpkgs/pull/457573 is to ensure that `apiKey` and `secretApiKey` never gets passed to the underlying service. So even if something else was setting those (but again, there isn't, as explained above), we absolutely should unset those here.

The only other way to fix this would be to replace `mkRemovedOptionModule` with a raw assertion. But I opted for the minimal diff that avoids pointless boilerplate.
