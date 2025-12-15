From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Minor `check-meta.nix` optimisations and cleanups
Date: Mon, 15 Dec 2025 13:43:28 +0000
Message-ID: <466947.rc2619493241@nixpkgs.nixlore.dev>
In-Reply-To: <466947.patch.660cecdc16ce@nixpkgs.nixlore.dev>
References: <466947@nixpkgs.nixlore.dev> <466947.patch.660cecdc16ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466947#discussion_r2619493241
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -467,115 +420,116 @@ let
> [...]
> +        remediation = remediate_allowlist "NonSource" (remediate_predicate "allowNonSourcePredicate") attrs;
>        }
>      else if hasDeniedBroken attrs then
>        {
> -        valid = "no";
>          reason = "broken";
>          errormsg = "is marked as broken";
> +        remediation = remediate_allowlist "Broken" (x: "");

```suggestion
        remediation = remediate_allowlist "Broken" (x: "") attrs;
```

This was the problem/fix for reference
