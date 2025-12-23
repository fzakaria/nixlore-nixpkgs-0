From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidraninja-ghidra-scripts: add useSwift overridable boolean
Date: Tue, 23 Dec 2025 15:14:04 +0000
Message-ID: <461604.r3608404862@nixpkgs.nixlore.dev>
In-Reply-To: <461604@nixpkgs.nixlore.dev>
References: <461604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461604#pullrequestreview-3608404862
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this approach is sort of fundamentally wrong. Consider the following quote from @edolstra's [PhD thesis](https://edolstra.github.io/pubs/phd-thesis.pdf) (p. 172)

> => “User environments are not a composition mechanism.”
> User environments can be used as a composition mechanism, since they bring applications together in the `PATH` of the user, where they can find each other through dynamic composition. But that is not how they should be used in general. Before we know it, users will be given installation instructions like this: “Application `foo` needs application `bar`, so you should run `nix-env -i foo bar`.” This is an abuse of user environments. If there is a dependency, it should be expressed in a Nix expression that for instance builds a wrapper around `foo` that allows it to find `bar`.

Perhaps an argument (`withSwift`? `useSwift`?) that defaults to false, and only adds swift support if it is set to true, could address this concern?
