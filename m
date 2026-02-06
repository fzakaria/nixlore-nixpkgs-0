From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Fri, 06 Feb 2026 20:17:41 +0000
Message-ID: <485453.rc2775855907@nixpkgs.nixlore.dev>
In-Reply-To: <485453.rc2766803121@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.rc2766803121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2775855907
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/default.nix b/lib/contracts/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +      importedModule = import module { inherit lib; };
> +    in
> +    mkContractFunctions {
> +      inherit (importedModule) mkConsumerOptions mkProviderOptions;
> +    }
> +    // {
> +      inherit (importedModule) description behaviorTest;
> +    };

I tried setting an option wrong, specifically setting [this one](https://github.com/NixOS/nixpkgs/pull/485453/changes/45bcadf48203f122e04be3a2ae54da66d78b2d61#diff-ef033c3c9dfe634dd4478a7eba6ca454fc5ef267a83475c85489eba321fb3f4aR73) to `true` instead of a path to a file and got:

```
       … while evaluating the option `nodes.machine.testing.hardcoded-secret.mysecret.output.path':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: A definition for option `nodes.machine.testing.hardcoded-secret.mysecret.output.path' is not of type `string'. Definition values:
       - In `nixpkgs/nixos/modules/testing/hardcoded-secret.nix': true
```

It doesn't seem too bad to me. TBH after checking in nixpkgs I still have no idea how to use `setDefaultModuleLocation`.
