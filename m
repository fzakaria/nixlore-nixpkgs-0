From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Thu, 05 Feb 2026 02:44:06 +0000
Message-ID: <485453.rc2766803121@nixpkgs.nixlore.dev>
In-Reply-To: <485453.patch.3fb7107833d5@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.patch.3fb7107833d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2766803121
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

This loses the module's filepath, which'll lead to confusing messages for errors generated from within the contract's code.

Along with my other suggestion of changing `mkConsumer` & `mkProvider` to return modules, you could use `lib.setDefaultModuleLocation` to let the module system know where the code is from, which will then be used for error messages.
