From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: split into multiple files using module system
Date: Thu, 14 Aug 2025 14:37:23 +0000
Message-ID: <431169.c3188695735@nixpkgs.nixlore.dev>
In-Reply-To: <431169@nixpkgs.nixlore.dev>
References: <431169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431169#issuecomment-3188695735
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @mightyiam, thank you for sharing this work, but I would prefer not to do it this way for Nixpkgs. I agree that the module system is nice to work with, especially when you have some experience with it. However, it does have some costs associated with it that I believe don't make for a good trade-off.
> 
> Advantages:
> 
>     * **Type checking**: a minor benefit, considering that the flake outputs don't change often, and need to be tested anyway. Not just in the sense of tests-vs-types, but since these types are runtime checks, you need to evaluate everything in order to check them, which is a challenge all of its own. This "evaluation logic" (expressions that cause Nix to evaluate the right things) is perhaps a better place to perform runtime checks, because then it doesn't get in the way of the evaluation of the things people need, and Nixpkgs gets evaluated a lot :)
> 
>     * **Separation of concerns**: can also be done with plain old `import`, in which case there's a performance benefit.
>       A module-based solution for this requires that both the reader and the evaluator evaluate all modules in order to see which definitions apply, and which files contribute to which flake output attributes.
> 
> 
> Disadvantages:
> 
>     * **Performance and debugging**: the way the module system implements type checking is that it sits between the implementation (definitions, `config`) and the option value. Instead of returning plain values, it returns thunks that implement the type checking, which may contain further such thunks with type checks, especially in case of attrsets, lists, and functions. Extensive use "infects" every expression, slowing it down.
>       Furthermore it becomes basically impossible to step through the evaluation of a simple `nixpkgs` flake output without stepping through a lot of unrelated module system code first.
> 
>     * **Loss of standard interface**: I've designed flake-parts carefully so that it's a broadly applicable module-based interface for flake outputs. This would present an alternative implementation that will inevitably gain traction, creating two incompatible standards. As the maintainer of flake-parts I'm open to discussions about a major version two, or merging into Nixpkgs. While competition can be good, I would not consider the differences of this implementation worthwhile to make the sacrifice of fragmentation and growing two "flake logic" ecosystems instead of one.
>       > Compared with flake-parts, this implementation is simple.
>       > Flake-parts is also simple and it contains a bit more "stuff" for good reasons. This implementation would have to grow to accommodate those requirements, even if that is not _your_ goal.
>       > -**Complexity**: The current flake.nix can be read as a normal Nix expression without having to understand any module system concepts. This makes it somewhat easier to understand how it works.
> 
> 
> My conclusion: Nixpkgs is a special flake, where performance and simplicity matter more than in most flakes, so I would propose to either keep flake.nix as it is, or to split it using plain Nix constructs, such as `import` and function calls.

seeing flake-parts merged into nixpkgs would be pretty cool tbh.
