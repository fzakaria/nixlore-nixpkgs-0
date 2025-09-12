From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/*: fix docs to use "returns" instead of "return"
Date: Fri, 12 Sep 2025 17:35:16 +0000
Message-ID: <442388.c3286284042@nixpkgs.nixlore.dev>
In-Reply-To: <442388@nixpkgs.nixlore.dev>
References: <442388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442388#issuecomment-3286284042
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diataxis

This is [Reference](https://diataxis.fr/reference/) documentation, and while that page does not prescribe sentence structure, it is noteworthy that the key principles are titled in imperative.

> The only purpose of a reference guide is to describe, as succinctly as possible, and in an orderly way. 

Consistent use of imperative for a brief introductory description is orderly _and succinct_ more so than present tense, which requires a semantically redundant subject. Grammatically incomplete sentences are not orderly.

Compare

> ### Map
>
> Apply a function to each list item.
>
> The return value is not strict in invocations of `f`; those are evaluated on demand after the new list is returned.

Title, imperative subtitle, present tense

> lib.mapAttrs: Use builtin when available
>
> This uses the faster primop by default, resorting to a slower implementation on old Nix versions.

Title, imperative subtitle (after `:`), present tense

Relevant git contributing docs:

> Describe your changes in imperative mood, e.g. "make xyzzy do frotz" instead of "[This patch] makes xyzzy do frotz" or "[I] changed xyzzy to do frotz", as if you are giving orders to the codebase to change its behavior.

-- [source](https://git-scm.com/docs/SubmittingPatches/2.33.0?utm_source=chatgpt.com#describe-changes)

Cherry-picking and applying a function are very similar tasks.

You could argue that cherry-picks manipulate software, but so does `map`. It is a higher order function, manipulating a behavior, turning any function into a function that operates on list items.
