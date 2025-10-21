From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: improve docs for 'lib.attrsets.recursiveUpdateUntil'
Date: Tue, 21 Oct 2025 14:58:44 +0000
Message-ID: <454140.rc2448673068@nixpkgs.nixlore.dev>
In-Reply-To: <454140.patch.eda04ce64e5a@nixpkgs.nixlore.dev>
References: <454140@nixpkgs.nixlore.dev> <454140.patch.eda04ce64e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454140#discussion_r2448673068
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1628,26 +1628,29 @@ rec {
> [...]
> -    replaced by the value of the second attribute set.
> +    Recursively updates attributes from `lhs` with attributes from `rhs`.
> +
> +    Returns a new attribute set containing all attributes from `lhs` and `rhs` recursively
> +    In case of conflicts the value from `rhs` takes precedence over the value from `lhs`.
> +
> +    If the given predicate (`pred`) returns `true`, the recursion stops
> +    and the value from `rhs` replaces the value from `lhs`.

This description (or the old one for that matter) is kind of all about recursion, but without saying along what this recursion is performed.
I'm not even sure that recursion is necessary for this description.

```suggestion
    "Update" `lhs` so that `rhs` wins for any given attribute path that occurs in both.

    Unlike the `//` (update) operator, which operates on a single attribute set,
    this function views its operands `lhs` and `rhs` as a mapping from attribute *paths*
    to values; that is to say a sequence of attribute names that describes the location
    in a nesting of attribute sets.

    The caller-provided function `pred` decides whether any given path is
    - `true`: a value in the mapping
    - `false`: an attribute set that's part of the nesting structure.

    `recursive` in the function name refers to ability to process attribute sets contained
    within attribute sets.
```

I don't know if this is better, but it's an example of explaining the function behavior without going into "recursion" which is somewhat of an implementation detail.
