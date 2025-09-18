From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: remove runtime reliance on third party CDNs
Date: Thu, 18 Sep 2025 16:54:43 +0000
Message-ID: <443964.c3308548232@nixpkgs.nixlore.dev>
In-Reply-To: <443964@nixpkgs.nixlore.dev>
References: <443964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443964#issuecomment-3308548232
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a really cool change. I didn't know lldap already had an `index_static.html` prepared for that.
> 
> However, I'd very much like us to guard against upstream changes, slipping through unnoticed.
> 
> I added some review commonts for incremental improvements, however, I think the easiest solution would be to use a [fixed-output derivation](https://nix.dev/manual/nix/2.18/language/advanced-attributes.html?highlight=outputhash) to loop with `curl -OL` over `libraries.txt` and `fonts.txt`.

Good catch. I thought about checking the hash of those files but I thought it would be better not to have a script loading than for the entire build to fail.
But since those assets would only change when updating the package it's probably best to catch it earliest. 

A fixed output derivation sounds like the best option. I haven't used them yet besides fetchers but I'll try to get it working. 

Also, this would mean that you can no longer override the src if those files change. I'm not sure if it's worth finding a solution for that.
