From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Sat, 21 Mar 2026 15:11:48 +0000
Message-ID: <500971.c4103536579@nixpkgs.nixlore.dev>
In-Reply-To: <500971@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#issuecomment-4103536579
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- "point where it felt easier to rewrite": no worries, I won't do it twice; but yes, it was easier to show, than to explain e.g. the setuptools idiosyncrasies.
- "revert tests to ...": whether you revert and re-apply, or iterate from the current state, please let's have the smallest tests in the docstrings, and the larger in the external file
- "test inspectability": validating the environment is just an extra assert, and even if you wanted interactive debugging, which you don't, it's one `yield` away, but honestly idc about any or that, I care about being able to tell if the test tests the right thing
- "clarity&formatting": this is just ricing
- "naming": the function absolutely _is_ mounts-specific, it's translating wildcards and symilnks on the host into guest paths in a very niche manner, it's walking the tree in a niche and a priori surprising fashion; at the same time it's not taking care of very many other ways in which the mounted paths might end up invalid: references other than symlinks (including store path references), submounts, ...; the docstring should say something like "complete/expand the list of mounts/patterns in such a way that the symlinks resolve correctly in the guest".
- whichever way you choose, please keep further commits additive for now so I'm able to pull without resetting, ty

Cheers

On 21 March 2026 13:05:33 UTC, Jacek Galowicz ***@***.***> wrote:
>tfc left a comment (NixOS/nixpkgs#500971)
>
>@SomeoneSerge Thanks for the feedback. I’m happy to move the tests back, but I’d like to align on our workflow to save us both some time.
>
>It feels like we’ve reached a point where it felt faster/easier for you to rewrite the implementation than to communicate the specific requirements upfront. This makes it difficult for me to verify the new logic against the original bugs, effectively doubling the work for both of us. Moving forward, if you have specific preferences for structure, please let me know—I’m more than willing to adapt the code to meet community standards once the technical goal is clear.
>
>Proposed Changes:
>
>- Revert tests to `test_....py`:
>  - Verifiability: Removing the one central `tidyUp` function of the test file allows for quick and easy terminal inspection of the correctness of all symlink scenarios after a `pytest` run, which is currently made more difficult by the fine grained use of the guard pattern (i'm all in towards using as many tight guards as possible in production code, but in the tests they make everything less inspectable).
>  - Code Clarity: Moving tests out of doctests reduces noise in the main application logic. Currently, the new added boilerplate makes it difficult for newcomers to distinguish between code that only exists for testing and the code that the app needs in production. We had less boilerplate in the external test case.
>  - Tooling: The current doctests aren't subject to black formatting, which impacts long-term maintainability.
>- Bug Fix: I will incorporate and fix the specific test case you identified.
>- Naming: I suggest reverting the function rename. The logic generically finds path closures by following symlinks; naming it after "mounts" (the current use case) is misleading, as the function itself is agnostic of mount-specific details.
>
>Let me know what you think. I'll proceed once we're on the same page so we can reach a mergeable state quickly without further rework.
>
