From: "justiceenunciate" <justiceenunciate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fennel discussion: Should Fennel be packaged individually or as a Lua Package?
Date: Sun, 05 Apr 2026 02:28:22 +0000
Message-ID: <506834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506834
X-GitHub-Login: justiceenunciate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description
In 2022 Fennel was moved from being manually packaged to being packaged as a Lua Package. ( https://github.com/NixOS/nixpkgs/pull/192846 )

However, I suspect that it's more correct for Fennel to be manually packaged like before, but I lack the expertise with Nix package sets, and Lua's in particular, to confirm, so I'd like to explore this further with folks who have the expertise and context.

All said though, I'd be more than happy to take on any work required, provided alignment on best practice.

## Requests
I'm hoping to understand:

1. Additional context on why Fennel was made a Lua module and the benefits of that approach
2. If that approach should be maintained, as well as:
  a. Recommended next steps if manual packaging of Fennel is better
  b. Recommended documentation changes if packaging Fennel as a Lua package is better

## Information
These are my observations and speculations so far.  I am not an expert with Nix though, so I invite corrections and clarifications! 🙂

## Benefits for Fennel as a Lua module
* [Teal](https://teal-language.org/), another language that compiles to Lua, is also packaged as a Lua module
* There are ostensible maintenance benefits from piggybacking on another package repository like Luarocks
* Because Fennel uses the Lua runtime and can utilize Lua packages, this may simplify configuration for some

## Benefits for Fennel as an individual module
* [Installing Fennel through Luarocks is not strictly recommended](https://fennel-lang.org/setup#downloading-fennel), despite its availability
  * Philosophically Fennel is not a Lua package, so unless you have a Lua / Fennel hybrid repository, you most likely won't see Fennel installed via Luarocks either
* Fennel packages like [fennel-ls](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/fe/fennel-ls/package.nix) or [fnlfmt](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/fn/fnlfmt/package.nix#L39) use `luaPackages.fennel` as a dependency, which prevents Fennel from establishing it's own global precedent for a standard Lua version outside of the Lua ecosystem.
* Unlike Teal, Fennel is not an extension of Lua with similar syntax; it's an entirely different language with a macro system and its own REPL, despite depending on the Lua runtime
* There is no apparent need for a Fennel executable with different Lua versions, e.g. a Lua51 Fennel vs. a Luajit Fennel (And for most folks, I'd wager this creates friction where it's unclear which Lua runtime you should use.)

## Other questions
* While changing Lua versions for a project is relatively simple, e.g. `pkgs.luajit.withPackages`, is it equally simple to use a different Fennel version and apply that to any Fennel dependencies? If not, how might a Fennel package maintainer deal with a version conflict?
* If Fennel were individually distributed, would we still need workarounds like rewriting the shebang as done in the [deps-fnl](https://github.com/NixOS/nixpkgs/blob/6201e203d09599479a3b3450ed24fa81537ebc4e/pkgs/by-name/de/deps-fnl/package.nix#L36) package?

What do you folks think?

Tagging @Misterio77, @teto, @emily-lavender, @luftmensch-luftmensch, @yisraeldov, and @chiroptical because I've mentioned your work here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/506834
