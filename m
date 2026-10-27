From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb_123: init at 12.3.4
Date: Tue, 27 Oct 2026 10:16:12 +0000
Message-ID: <534850.c6439233708@nixpkgs.nixlore.dev>
In-Reply-To: <534850@nixpkgs.nixlore.dev>
References: <534850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534850#issuecomment-6439233708
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI from the Lint
> 
>     * Attribute `mariadb_123` is a new package with `strictDeps` unset or set to `false`.
>       Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
>       (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
> 
>     * Attribute `mariadb_123` is a new package with `__structuredAttrs` unset or set to `false`.
>       Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
>       (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
>       This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.

i didnt do that because it would also touch all other mariadb version, i dont think that should be part of this pr, but rather a separate one. i can open one, we can merge that then and afterwards this pr.
as an alternative i can also do something like this 
```
strictDeps = lib.versionAtLeast finalAttrs.version "12.3";
```

i'd also like to bump the mariadb default version for the next release (which would also be a followup pr)

> I did some tests for basic functionality, seems like everything works correctly.

yeah, also build for me and i did some tests and found no issues
