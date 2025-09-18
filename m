From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: remove runtime reliance on third party CDNs
Date: Thu, 18 Sep 2025 14:24:38 +0000
Message-ID: <443964.r3240036948@nixpkgs.nixlore.dev>
In-Reply-To: <443964@nixpkgs.nixlore.dev>
References: <443964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443964#pullrequestreview-3240036948
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a really cool change. I didn't know lldap already had an `index_static.html` prepared for that.

However, I'd very much like us to guard against upstream changes, slipping through unnoticed.

I added some review commonts for incremental improvements, however, I think the easiest solution would be to use a [fixed-output derivation](https://nix.dev/manual/nix/2.18/language/advanced-attributes.html?highlight=outputhash) to loop with `curl -OL` over `libraries.txt` and `fonts.txt`.
