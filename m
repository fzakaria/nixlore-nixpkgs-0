From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename fetchzip -> fetchArchive
Date: Mon, 15 Nov 2021 18:07:52 +0000
Message-ID: <142204.c969179088@nixpkgs.nixlore.dev>
In-Reply-To: <142204@nixpkgs.nixlore.dev>
References: <142204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142204#issuecomment-969179088
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also it is one when evaluating with `config.allowAliases = false`.

This is an undocumented config item, intended for internal CI. If you use it in your own systems and projects, that is a personal choice; not one of the general user base. _That said, churn does have a cost,_ because users want to be warning-clean. This puts a burden on maintainers, regardless of how simple a change may be.
I have failed to recognize this recently when reviewing the `literalExpression` change and I still feel bad about it, but it was too late to make a final improvement that would have helped downstream maintainers. See, while the change looked simple, it wasn't for the maintainers, because the "new way" wasn't available in older versions that they still needed to support.

So what's missing in our current approach to such small changes is a waiting period; waiting until _all_ supported versions of Nixpkgs support the new way, before even introducing a warning, because the warning will make users trigger the maintainers too soon.
