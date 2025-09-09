From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.cc-wrapper.supported: update list of aliases
Date: Tue, 09 Sep 2025 19:41:47 +0000
Message-ID: <441108.c3272045273@nixpkgs.nixlore.dev>
In-Reply-To: <441108@nixpkgs.nixlore.dev>
References: <441108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441108#issuecomment-3272045273
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t love the `meta.available` thing, because it means `lib.meta.availableOn stdenv.hostPlatform renamedPackage` isn’t caught on Hydra and isn’t warned about in user configs until it becomes a throw.

Shouldn't this be caught where `renamedPackage` is passed into the expression via `callPackage` already?

For the cases where it's not: With the dummy-derivation approach, `lib.meta.availableOn` could be another candidate to just check `<2nd-arg>._alias` and fail if it's true.

> Eh – we’re already relying on the scoping/splicing machinery to make `__aliases` real

With my approach of putting the aliases into `by-name`, the `_aliases` thing would be created *from* filtering the scope of `_alias = true`. I wasn't able to make that work, yet, so not sure whether I'd hit more infinite recursion...

So maybe we'd need a combination of `_aliases = { }` on the scope and `._alias = bool` on each alias to handle all cases.
