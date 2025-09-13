From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Sat, 13 Sep 2025 10:40:09 +0000
Message-ID: <441204.rc2346350768@nixpkgs.nixlore.dev>
In-Reply-To: <441204.rc2345620562@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev> <441204.rc2345620562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#discussion_r2346350768
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/exclude.nu b/maintainers/scripts/haskell/exclude.nu
> @@ -0,0 +1,43 @@
> [...]
> +    let transitive_broken = $transitive_broken_config | open | get dont-distribute-packages
> +    let stackage = $stackage_config | open | get default-package-overrides | parse "{name} {constraint}"
> +
> +    $broken ++ $transitive_broken
> +    | where ($it not-in $stackage.name)
> +    | par-each {|package|
> +        try {
> +            let updated = http get $"https://hackage.haskell.org/package/($package)/upload-time" | into datetime

Even though this endpoint is called "upload time", it actually includes revision updates.

Take `aeson` for example. On [hackage](https://hackage.haskell.org/package/aeson) I currently get these numbers:
- Revised: 2025-06-17
- Uploaded: 2025-06-11

```
% curl https://hackage.haskell.org/package/aeson/upload-time -H "Accept: application/json"
2025-06-17T19:59:02Z
```
