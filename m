From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymap-drawer: init tests
Date: Sat, 18 Oct 2025 17:14:22 +0000
Message-ID: <452948.rc2442507405@nixpkgs.nixlore.dev>
In-Reply-To: <452948.rc2442441461@nixpkgs.nixlore.dev>
References: <452948@nixpkgs.nixlore.dev> <452948.rc2442441461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452948#discussion_r2442507405
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
> @@ -18,18 +19,29 @@
> [...]
> +    let
> +      attrs = if lib.isFunction attrsOrFn then attrsOrFn finalAttrs else attrsOrFn;
> +      finalAttrs = attrs // {
> +        inherit finalPackage;
> +      };
> +      finalPackage = buildPythonPackage attrs;
> +    in
> +    finalPackage;

> Of course, this is a subjective opinion and someone could rightfully disagree.

Yes, on this one I do disagree 🙂

I'd like to avoid large whitespace-only diffs going back and forth, which make the history noisier and reduce the usefulness of `git blame`.  
Using `git-blame-ignore-revs` feels like overkill for such a small stylistic change.

Mixin/wrapper functions are a fairly common pattern for applying additional logic or features without introducing unnecessary nesting or indentation.  
This can improve readability (through encapsulation) and, as in this case, help avoid unnecessary diffs.

For example, similar patterns appear elsewhere in nixpkgs:

- https://github.com/NixOS/nixpkgs/blob/563b5142120c61c009c6996ca7d79c700b8af2b2/pkgs/applications/editors/vim/plugins/overrides.nix#L130-L142  
- https://github.com/NixOS/nixpkgs/blob/563b5142120c61c009c6996ca7d79c700b8af2b2/lib/modules.nix#L103-L110

> That happens regularly.

Sure, though frequency alone doesn’t necessarily make a given approach ideal — I’d like to err on the side of minimizing unnecessary churn in this case.

---

That said, I’m happy to compromise:

> If this is the only blocker, I can drop the polyfill in favor of a minimal wrapper instead.
