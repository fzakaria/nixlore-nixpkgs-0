From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/services: fix test expectations for the reload options
Date: Mon, 27 Jul 2026 11:48:37 +0000
Message-ID: <545732.rc3656778929@nixpkgs.nixlore.dev>
In-Reply-To: <545732.patch.35963724cf7b@nixpkgs.nixlore.dev>
References: <545732@nixpkgs.nixlore.dev> <545732.patch.35963724cf7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545732#discussion_r3656778929
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/test.nix b/lib/services/test.nix
> @@ -91,10 +91,16 @@ let
> [...]
> +  failures = lib.filter (a: !a.assertion);
> +
>    filterEval =
>      config:
>      lib.optionalAttrs (config ? process) {
> -      inherit (config) assertions warnings process;
> +      inherit (config) warnings;
> +      assertions = failures config.assertions;

```suggestion
      # Technically we could check the presence of all assertions regardless,
      # But this would lead to unnecessary churn that duplicates coverage that
      # should be achieved in assertion-specific tests anyway.
      assertions = failures config.assertions;
```
