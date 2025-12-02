From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases: remove old throwing lua and writers aliases
Date: Tue, 02 Dec 2025 10:08:20 +0000
Message-ID: <456468.c3601230659@nixpkgs.nixlore.dev>
In-Reply-To: <456468@nixpkgs.nixlore.dev>
References: <456468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456468#issuecomment-3601230659
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That "supporting code" was neither needed before, nor will it "obviously" be needed again. With the frequency of aliases added for lua-modules over the years (6 aliases in 3+ years...), it is entirely thinkable that this just won't matter anymore the next time an alias needs to be added. Also note that this "infrastructure" has been copied from node-packages.nix (there are even still references to node-packages.nix and its `remove-attrs.py` script...), which likely had to deal with *a lot more* aliases, at least in the past.

Adding new aliases will be as easy as adding a `lib.optionalAttrs config.allowAliases { aliases = throw "abc"; }` in the right place - the same way it is done in many other places across the tree. No need for this overly complicated stuff.
