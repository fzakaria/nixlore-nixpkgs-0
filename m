From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation needed for migrating Grafana secret key
Date: Sun, 08 Mar 2026 18:19:35 +0000
Message-ID: <495278.c4019718239@nixpkgs.nixlore.dev>
In-Reply-To: <495278@nixpkgs.nixlore.dev>
References: <495278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495278#issuecomment-4019718239
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, turns out that I misunderstood what the doc I linked was about, apologies! See https://github.com/NixOS/nixpkgs/pull/497976 for a correct fix (with context).

Long story short, there are no official ways to rotate that specific secret (and the encrypted data is unauthenticated, so you don't notice at decrypt that you're getting gibberish) but downstream tools that I just tested and confirmed that they behave correctly. In the linked PR I updated the docs to recommend either keeping the old secret if that fits your threat-model & setup (+mentioning the explicit secret) or using said tool.

I believe your requests are addressed with this follow-up. Please let me know what you think / if you're missing something.

> after setting a new key and doing nothing else

Are you having any secrets configured in your data-source such as basic-auth credentials? Otherwise this probably didn't affect anything at all on your end.
