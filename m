From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mismatch between build-time and runtime for some Emacs builtin packages
Date: Tue, 06 Oct 2026 03:10:35 +0000
Message-ID: <483425.c6008544802@nixpkgs.nixlore.dev>
In-Reply-To: <483425@nixpkgs.nixlore.dev>
References: <483425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483425#issuecomment-6008544802
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think generally we should try to just use the builtin version unless something is especially broken.

I think the other way around is more frequently correct, but I don't think there's a single answer that's correct for all built-in packages.

There are a few cases:

1) "problematic" packages like the ones described by jian-lin, where the package is still actively updated (sufficiently so a user might legitimately pull in or want to use a newer version without waiting for the next Emacs release to include it) that make changes to macro expansion that affect byte compilation of their dependents. Another example of this is transient: Emacs 31.1 has transient 0.13.3 built in, and the most recent release (see https://github.com/magit/transient/blob/main/CHANGELOG) has only relatively minor changes relative to it, but previous Emacs releases had significantly older versions (sticking to those would not have worked, sticking to 0.13.3 forever likely won't work either). And transient has enough macro use it's prone to breakage in dependents triggered by version skew between byte compilation and runtime (this is not hypothetical, there are a decent number of bug reports in the magit issue tracker where the fix included "update transient and recompile magit and all other packages depending on transient").

2) Highly stable packages (stable enough backwards-incompatible changes involving byte compilation are unlikely).

3) Packages no longer maintained outside Emacs. Example: which-key. `pkgs.emacs.pkgs.which-key` grabs it from https://github.com/justbur/emacs-which-key/, which is an archived repository containing a version that is a few commits behind the version built into Emacs 31.1 (...which may "just" be a bug and nixpkgs should now prefer the elpaDevel version over the melpa version, but still it's something to watch out for...). Also use-package for similar reasons (`pkgs.emacs.pkgs.use-package` gets me the 2.4.6 release from ELPA stable, which is from 2024).

4) Packages only available outside Emacs for compatibility reasons. Example: [cl-generic](https://cgit.git.savannah.gnu.org/cgit/emacs/elpa.git/tree/cl-generic.el?h=externals/cl-generic#n69), which tries hard to do nothing on Emacs >= 25.1 (including an autoload hack moving itself to the back of load-path).

As long as both (1) and (3) (and to a lesser extent (4)) exist, there is no simple general solution.

If we can avoid (3), "always use the external version" seems sometimes a bit wasteful but at least correct. And avoiding (3) seems more doable to me than avoiding (1): avoiding (1) would mean users are stuck with the built-in version of things like eglot, transient and org that are changing rapidly enough that'd be undesirable.

There is the simple but not so general solution of depending on the external version if it's known to be newer than the built-in (still not trivial because comparing versions is hard: `pkgs.emacs.pkgs.editorconfig.version` is 20260118.718, is that newer or older than the 0.11.0 bundled with Emacs 31.1?).

Automatically nulling out dependencies with overrideScope if they're not needed may be possible but fiddly....

(I dug into this a bit over in https://github.com/marienz/nix-doom-emacs-unstraightened/issues/135#issuecomment-4991609019, see there for more examples of packages where comparing the internal and external version seemed non-trivial)
