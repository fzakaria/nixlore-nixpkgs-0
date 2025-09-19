From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] cmake: drop `fixCmakeFiles` hook
Date: Fri, 19 Sep 2025 16:20:44 +0000
Message-ID: <442167.c3312833754@nixpkgs.nixlore.dev>
In-Reply-To: <442167@nixpkgs.nixlore.dev>
References: <442167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442167#issuecomment-3312833754
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is impressive work. What sort of feedback and testing are you looking for, @emilazy?

Uh, good question.

As I say in the commit messages, the hook was introduced back in the mists of time for some Linux KDE 4 stuff, probably before there was any build sandboxing. Nominally the current benefit of the hook – other than “just dropping it broke the build of CMake itself a while back” – is “avoid stuff from the system leaking into development shells and non‐sandboxed builds on Darwin and non‐NixOS Linux”.
That’s pretty much a pervasive problem with all build systems, but if you want to justify it, you can say that CMake modules seem to like to hardcode paths more often than Autotools and Meson builds seem to. A lot of them are out‐of-tree and so we can’t do anything about them if we’re dropping the hook other than patching one‐by‐one (perhaps with an opt‐in hook for repeat offenders, or at least having a hook that is more scoped to detect and patch specific modules), but we can at least patch the ones shipped with CMake itself.

The *downside* of the hook is that it it’s a gross mass regular expression replacement that mangles paths, including things like `./src/opt/stands/for/optimized`, or seemingly “absolute” paths on Darwin that are actually load‐bearing and relative to the SDK. So that’s why we really want to get rid of it, and I err on the side of only dealing with purity issues beyond the CMake package itself once they observably become a problem – proper sandboxing is the only true fix for those, anyway. I suspect that most of what remains in the patch that replaces the hook is basically unnecessary and that over time we can cut it down significantly, since preventing leaks of the system into development shells is kind of impossible and Darwin needs a sandbox good enough to enable by default. But this is intended as a conservative change for now.

We’ve collectively built a lot of stuff with this on Linux and (on a previous version of the patch) Darwin, so there’s been a reasonable level of practical validation. OTOH, my Darwin builds have been sandboxed, so we’ve had relatively little detection of potential purity issues.

The kind of review I’d ideally hope for would require CMake expertise that I’m not sure we have on tap. We’re probably just going to merge this within the next day regardless, so basic cross‐checking is the most valuable thing. https://github.com/NixOS/nixpkgs/pull/442167/commits/dda6c95d519d120c739ff0ca215efb41a7bbf698 and https://github.com/NixOS/nixpkgs/pull/442167/commits/1ade29ef68e4f17c4ecc7293842d96444ee983e5 can be ignored as being huge patches that are entirely rote and mechanical, unless someone really feels like reproducing them; the other commits here involve some judgement calls and rearranging of logic, so could use looking over. In descending order of priority, something like:

1. Does the final state of the patch have any changes that look obviously bad?

2. Are there any cases where the changes to the patch in a commit don’t seem to obviously line up with what the commit says it does?

3. Does it make sense to drop the call to `brew` to find the Homebrew installation path in https://github.com/NixOS/nixpkgs/pull/442167/commits/28b88d869fd08ce86cc5565e8930fa8dab428c46, but leave in the `xcode-select -print-path` call so that the Nixpkgs CMake can find the native compiler tools where relevant? Neither of them matter inside a Nix build – even unsandboxed – unless `/usr/bin` or `/usr/local/bin` or `/opt/homebrew/bin` get added to the executable search path, but I don’t know what the right thing is here for development shells, which I haven’t tested at all.

   (In writing this, I think I have talked myself out of this inconsistency, so I might change it before merge. I don’t know whether “if `brew` is on the `$PATH` you can have Homebrew too, it’s fine” or “no looking at the system stuff ever” is the right call. The latter makes our behaviour diverge from upstream CMake outside of a Nix development shell for the sake of making those more pure. Maybe the best solution here is to check for the relevant Nix environment variable and adjust behaviour accordingly, but then that’s more moving parts to the patch. I’ll probably just drop the `xcode-select` call and we can revisit this later. But this is the kind of thing it’d be especially helpful to have feedback on, particularly from people who use Nixpkgs CMake on Darwin in development shells or outside of Nix environments entirely.)

4. Could the CPack changes in https://github.com/NixOS/nixpkgs/pull/442167/commits/71ce6702e2b042f9bc990827c576f0bbf01e57fe actually cause any issues, given that IIRC some packages use CPack as part of their build/installation process? Is my idea of what they’re being used for accurate? Similarly for https://github.com/NixOS/nixpkgs/pull/442167/commits/33adeef8411fefdcfbf86f215f980fdf3b53a98b and https://github.com/NixOS/nixpkgs/pull/442167/commits/d2f96c57bcb22b0a166219896452b86fc8ccc86f.

5. Does https://github.com/NixOS/nixpkgs/pull/442167/commits/bf5e08f25ea4abf05a216802c19422d36b8dfdca make sense? There are lots of ways to detect the distribution version. We expose the `sw_vers` results on macOS. The cases where it sniffs in ways that could affect development shells on non‐NixOS Linux seem weird, though. I dunno.

6. Is https://github.com/NixOS/nixpkgs/pull/442167/commits/c57db6dbdb8a29284cb3aec5244b3dc36623dcc3 going to break TLS stuff? It changes behaviour. I think some of those paths exist sometimes inside the sandbox on Linux. I believe curl will find the CA certificates fine by itself, though…? But I don’t know exactly how all this stuff wires up together in CMake.

7. Am I right about https://github.com/NixOS/nixpkgs/pull/442167/commits/45039c1b7b73d2019d360a956cb30f1336f0fc97? How does the NDK sysroot stuff even work with our Android build environment? (cc @numinit?)

8. Do we have any hope of convincing CMake upstream to just do less of this kind of path‐guessing thing in general?

(Diffs‐of‐diffs are kind of weird. You can manually re‐apply these patches on top of CMake 4.1.1 if you want to see the changes without getting confused by green lines that are actually getting deleted.)

Anyway, probably we will just actually find out if any of this stuff is problematic once it reaches users, in the end. The patch will at least be more legible about what’s actually being changed. But I’d still appreciate any review and feedback in the limited window we have before it’s going to merge.
