From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] rundeck-cli: replace `jdk` with `jre11_minimal_headless`
Date: Sat, 23 Aug 2025 19:01:31 +0000
Message-ID: <436204.rc2296263920@nixpkgs.nixlore.dev>
In-Reply-To: <436204.patch.233f596f83ac@nixpkgs.nixlore.dev>
References: <436204@nixpkgs.nixlore.dev> <436204.patch.233f596f83ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436204#discussion_r2296263920
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5773,6 +5773,10 @@ with pkgs;
>    jre = jdk;
>    jre_headless = jdk_headless;
>  
> +  jre11_minimal = callPackage ../development/compilers/openjdk/jre.nix {
> +    jdk = jdk11;
> +    jdkOnBuild = buildPackages.jdk11;
> +  };

CI is complaining that this adds a new package outside of by-name.

https://github.com/NixOS/nixpkgs/actions/runs/17176362272/job/48732821185#step:6:182

> - Attribute `pkgs.jre11_minimal` is a new top-level package using `pkgs.callPackage ./pkgs/development/compilers/openjdk/jre.nix { /* ... */ }`.
>   Please define it in pkgs/by-name/jr/jre11_minimal/package.nix instead.
>   See `pkgs/by-name/README.md` for more details.
>   Since the second `callPackage` argument is not `{ }`, the manual `callPackage` in pkgs/top-level/all-packages.nix is still needed.
>
> This PR introduces additional instances of discouraged patterns as listed above. Merging is discouraged but would not break the base branch.

I'd need to check if it has since been moved to by-name on master, if so I'll backport that too in this PR. Otherwise we'll need to bypass "required status checks".

---

I'm not convinced these kinda "advisory" nixpkgs-vet warnings should block CI. It'd certainly be an issue if we added merge queues or removed nixpkgs-committers from the ruleset bypassers. @NixOS/nixpkgs-ci have we discussed this yet?

Backref:
- https://github.com/NixOS/nixpkgs/issues/424273
- https://github.com/NixOS/org/issues/130#issuecomment-3217591497
