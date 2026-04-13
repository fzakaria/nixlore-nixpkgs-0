From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Single package fixpoint step 2: add `mkPackage`
Date: Mon, 13 Apr 2026 08:02:31 +0000
Message-ID: <509008.rc3071609475@nixpkgs.nixlore.dev>
In-Reply-To: <509008.patch.b8b99fc2e718@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev> <509008.patch.b8b99fc2e718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008#discussion_r3071609475
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
> @@ -0,0 +1,626 @@
> [...]
> +      drvAttrs = derivationArg // checkedEnv;
> +      drvOutAttrs = builtins.derivationStrict this.drvAttrs;
> +      public =
> +        old.public
> +        # Mirror legacy `extendDerivation`'s behaviour of exposing
> +        # the raw derivation args (src, patches, name, pname,
> +        # version, ...) on the package attrset so downstream tools
> +        # that read them directly (e.g.

Omitting those was intentional!
Blanket exposing all internals is a really bad idea, because it makes it so you can't reason about downstream effects. Anything could break everything.
Unfortunately Nixpkgs barely has any engineering discipline, but let's not just give up on that :)
The way I'd like this to work is that an `internals` attribute *can* be accessed, containing information like this, and the presence of `.internals` in consumer code signals that there's tech debt to resolve.
