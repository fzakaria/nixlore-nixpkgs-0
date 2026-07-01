From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: document when newer builtins become usable
Date: Wed, 01 Jul 2026 06:19:44 +0000
Message-ID: <537279.rc3503675652@nixpkgs.nixlore.dev>
In-Reply-To: <537279.patch.143f125da8f3@nixpkgs.nixlore.dev>
References: <537279@nixpkgs.nixlore.dev> <537279.patch.143f125da8f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537279#discussion_r3503675652
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/newer-builtins.section.md b/doc/functions/newer-builtins.section.md
> @@ -0,0 +1,38 @@
> +# Using Newer Builtins {#sec-newer-builtins}
> +
> +Newer versions of Nix sometimes create new builtin functions, which can add new functionality or be more efficient versions of existing functions in `lib`.
> +However, these new builtins can only be used in limited ways for a significant period of time after they were added.
> +This is because of Nixpkgs' compatibility promise with older versions of Nix.
> +
> +The oldest version of Nix that Nixpkgs supports is listed in `lib/minfeatures.nix`.

No, that's not correct. The version listed in `lib/minfeatures.nix` is a version that is not going to be changed ever again. This is because Lix will always report that version, no matter what actual Lix-version they have.

That's why it's called min**features**, not min**version**, anymore.

You can use builtins once they are supported by all supported versions of Nix and Lix, essentially. You'll have to add a "feature" to the list in `minfeatures.nix`, similar to the `nixVersion` builtin.
