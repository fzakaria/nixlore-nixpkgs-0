From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.overriding: refactor and allow non-bool expected value
Date: Thu, 30 Oct 2025 18:40:57 +0000
Message-ID: <456848.rc2479158628@nixpkgs.nixlore.dev>
In-Reply-To: <456848.patch.ffca1c4197f5@nixpkgs.nixlore.dev>
References: <456848@nixpkgs.nixlore.dev> <456848.patch.ffca1c4197f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456848#discussion_r2479158628
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -309,14 +305,35 @@ let
> [...]
> -  ) tests;
> -}
> +  + lib.optionalString (lib.any (v: !v) (lib.attrValues finalAttrs.testResults)) ''
> +    {
> +      echo "ERROR: tests.overriding: Encountering failed tests."
> +      for testName in "''${!testResults[@]}"; do
> +        if [[ -z "''${testResults[$testName]}" ]]; then
> +          echo "- $testName" >&2

This one line accidentally kept a redundant redirect:

```suggestion
          echo "- $testName"
```
