From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.nixpkgs-plugin-update: init from maintainer script
Date: Tue, 21 Oct 2025 20:49:10 +0000
Message-ID: <453943.rc2449664832@nixpkgs.nixlore.dev>
In-Reply-To: <453943.rc2447624792@nixpkgs.nixlore.dev>
References: <453943@nixpkgs.nixlore.dev> <453943.rc2447624792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453943#discussion_r2449664832
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -403,6 +396,7 @@ def add(self, args):
>  
>              autocommit = not args.no_commit
>              if autocommit:
> +                assert editor.nixpkgs_repo is not None

I don’t understand what you mean. The type-checking instructions were already in the header of the file; it just regressed over time due to a lack of automated testing.

This particular assertion is required because `editor.nixpkgs_repo` is first initialized to `None` and then set in `run()`, but `commit()` does not accept `None`. The only time this `assert` breaks is when there would be a less informative crash afterwards – it is just there to let the type‐checker know that it can assume it is initialized by this point.

An alternative would be to remove the initialization of `editor.nixpkgs_repo` to `None` and allow it to be *undefined* until it is initialized, but that feels even less clean to me.

Can you explain what you are concerned about this breaking, and what you would prefer to be done instead?
