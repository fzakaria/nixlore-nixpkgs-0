From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icalendar-anonymizer: init at 0.1.4
Date: Thu, 19 Nov 2026 10:45:48 +0000
Message-ID: <590282.rc4627563523@nixpkgs.nixlore.dev>
In-Reply-To: <590282.rc4627451942@nixpkgs.nixlore.dev>
References: <590282@nixpkgs.nixlore.dev> <590282.rc4627451942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590282#discussion_r4627563523
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icalendar-anonymizer/package.nix b/pkgs/by-name/ic/icalendar-anonymizer/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    test = [
> +      click
> +      coverage
> +      hypothesis
> +      pytest-asyncio
> +      pytest-cov
> +      pytest-httpx
> +    ];

I am aware of this and I did prune things like `pytest` from this list. The rest are mostly dependencies which the test requires, and removing them here only means moving them to `nativeCheckInputs`, which would have the same effects.

I'm also of the opinion that keeping them under optional-dependencies would be nice for examining and re-using them in other situations (e.g. outside Nixpkgs), but I'm happy to hear what others think.
