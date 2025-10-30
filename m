From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.overriding: refactor and allow non-bool expected value
Date: Thu, 30 Oct 2025 12:41:44 +0000
Message-ID: <456848.rc2477951285@nixpkgs.nixlore.dev>
In-Reply-To: <456848.patch.ffca1c4197f5@nixpkgs.nixlore.dev>
References: <456848@nixpkgs.nixlore.dev> <456848.patch.ffca1c4197f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456848#discussion_r2477951285
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -309,14 +309,34 @@ let
> [...]
>      touch $out
> +    for testName in "''${!testResults[@]}"; do
> +      if [[ -n "''${testResults[$testName]}" ]]; then
> +        result=success
> +      else
> +        result=fail
> +      fi
> +      echo "$testName $result"

Alternatively, we _could_ inline the `echo` to be closer to the prior impl:

```suggestion
      if [[ -n "''${testResults[$testName]}" ]]; then
        echo "$testName success"
      else
        echo "$testName fail"
      fi
```

I think this is simpler to read.
