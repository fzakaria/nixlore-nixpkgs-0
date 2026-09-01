From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 01 Sep 2026 11:06:11 +0000
Message-ID: <557896.c5492984794@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#issuecomment-5492984794
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ll look at  the others later when I have time tonight or tomorrow. During my work on adding 6.3.3, I found a bug in the definition of `mkBootstrapSwiftPackages`: `swift_version` should be `swift_release`. It doesn’t matter for 6.2.4 (because it’s not used), but I want to fix it here. I plan to push that when I address the other issues.

> Also, since you put so much effort into making each commit independently consistent and non-breaking, maybe you'd want to squash those two:
> 
>     19bb29ce9cc1 swiftPackages_ng: rename to swiftPackages
>     d2d356b7caac swiftPackages: delete Swift 5.10.1 package set
> 
> Since `d2d356b7caac` breaks the tree; which is then restored to normal by `19bb29ce9cc1`.

I had removed all references to `swiftPackages` before doing the deletion, so it shouldn’t have broken the tree. However, https://github.com/NixOS/nixpkgs/pull/552881 was merged last week, which added another reference to it. I’ll add a fix for that package as well.
