From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Fri, 06 Feb 2026 21:53:47 +0000
Message-ID: <485453.rc2776157201@nixpkgs.nixlore.dev>
In-Reply-To: <485453.rc2766803121@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.rc2766803121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2776157201
X-GitHub-Login: ThinkChaos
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

I mean if the contract itself has a bug, say during development. Not the user code.  
So for instance I added `config.dummy = "plz-fail";` to the secret contract's `mkConsumerOptions` submodule type ([here](https://github.com/ibizaman/nixpkgs/blob/3fb7107833d554c3884c449b040f245b5d0aa10b/lib/contracts/secrets.nix#L22)), and got this error:
```plain
error: The option `nodes.machine.testing.hardcoded-secret.mysecret.input.dummy' does not exist. Definition values:
- In `/nix/store/pcsb7z45hwi5y5yhl91slz1443p3i78f-source/nixos/modules/testing/hardcoded-secret.nix': "plz-fail"
```

It confusingly points to `nixos/modules/testing/hardcoded-secret.nix` since that's what the closest `_file` attr contains. When the error was actually in `lib/contracts/secrets.nix`.
