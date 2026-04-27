From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Mon, 27 Apr 2026 09:40:53 +0000
Message-ID: <509615.rc3146305266@nixpkgs.nixlore.dev>
In-Reply-To: <509615.rc3142018830@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.rc3142018830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3146305266
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -69,43 +74,36 @@ let
> [...]
>            echo "Running type check (enable/disable: config.skipTypeCheck)"
>            echo "See https://nixos.org/manual/nixos/stable/#test-opt-skipTypeCheck"
>  
> -          mypy  --no-implicit-optional \
> -                --pretty \
> -                --no-color-output \
> -                testScriptWithTypes
> +          ty check --error-on-warning testScriptWithTypes

I'd prefer to find a solution in here: downstream tests will also have this problem and we added the decorator to not break tests immediately, no? Most importantly I believe that we should aim to be somewhat consistent in what people can expect, especially given the amount of (don't get me wrong, really valuable!) changes.

So ways I see forward are:

* we accept that the way it is (not my preferred solution though)
* we remove `error-on-warning` (maybe check with `ty explain rule` what we'd miss then and if that's acceptable)
* the hacky, but correct solution would be:
    * we do `ty check --error-on-warning --ignore deprecated`
    * after that we do `ty check` and ignore all rules except deprecated (we can assemble the list with `ty explain rule --output-format json` and a `jq` snippet)

Perhaps we should try to figure out some guidelines for what people can expect and what they can't? Not in this PR, of course. I may think of something in the upcoming weeks and file a draft PR for that then.
