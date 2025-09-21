From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 21 Sep 2025 15:58:36 +0000
Message-ID: <442066.rc2366288851@nixpkgs.nixlore.dev>
In-Reply-To: <442066.rc2366274444@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.rc2366274444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2366288851
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-timeline-io/package.nix b/pkgs/by-name/op/open-timeline-io/package.nix
> @@ -0,0 +1,5 @@
> +{
> +  type = "alias";
> +  release = "25.11";
> +  package = "opentimelineio";
> +}

So there are a couple of things going on here:
- We can't `callPackage`, because then the "argument is an alias" check won't work - it hits infinite recursion, because we have no way of telling whether something is an alias *before* we do `callPackage`. *If* we're happy to give up on that check, which I am not sold on, yet, we can probably also put this behind `callPackage`.
- If we wanted to have overrides, we could still have this as an attrset, but have a function inside, like `override = { foo, bar }: bar.override { foo }` or whatever (don't worry the details, just meant to say that we can have a function *in* the attrset, too)
- Yes, this will cause fewer complications with `.override` if we want overriden aliases to be done via this system as well.
