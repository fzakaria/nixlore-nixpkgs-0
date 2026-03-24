From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.modules: default to `emptyValue`
Date: Tue, 24 Mar 2026 08:30:26 +0000
Message-ID: <500104.rc2979855801@nixpkgs.nixlore.dev>
In-Reply-To: <500104.patch.4c7577dd9491@nixpkgs.nixlore.dev>
References: <500104@nixpkgs.nixlore.dev> <500104.patch.4c7577dd9491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500104#discussion_r2979855801
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -3393,6 +3393,55 @@ runTests {
> [...]
> +        inherit
> +          (evalModules {
> +            modules = [ module ];
> +          })
> +          options
> +          ;
> +      in
> +      filter (


Lets just do: 

```suggestion
     {
         inherit (eval.options) "empty-value";
     }
```

Less filter magic to understand the test
