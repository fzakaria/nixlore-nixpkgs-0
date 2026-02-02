From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-options-doc: builtins.toFile creates options.json without proper store path context
Date: Mon, 02 Feb 2026 15:27:57 +0000
Message-ID: <485682.c3835868769@nixpkgs.nixlore.dev>
In-Reply-To: <485682@nixpkgs.nixlore.dev>
References: <485682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485682#issuecomment-3835868769
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im actually not sure I successfully solved the issue.

I improved the derivation. It was still a sound change. There was no harm in merging what I did.

Im 90% sure I solved the issue. But I might have just changed the warning from warning about `builtins.toFile` over to `builtins.derivation`. Im getting a warning for that now, but I am also doing some strange things with the docgen on my end and I think my new warning is from that and not this. Im going to need someone to double check that I succeeded or not.

However, if this does not solve it, I would assume that `pkgs.writeText` would not have either, as that is what `pkgs.writeText` does.

Regardless we NEED to strip them, as otherwise we will have to build a lot of packages to build the docs.

It is not a small performance optimization to discard the context. It is the only one that really matters. As otherwise you would build a large portion of nixpkgs to build the docs.

Edit: I found my new warning. It was indeed from my personal modifications and not from using passAsFile on these. I am more sure that I successfully solved the issue now. __structuredAttrs also works, which I used in my docgen for my wrapper modules project
