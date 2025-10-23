From: "carlostome" <carlostome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] agda: parameterize agda infrastructure by Agda executable name
Date: Thu, 23 Oct 2025 07:40:33 +0000
Message-ID: <452961.rc2454214987@nixpkgs.nixlore.dev>
In-Reply-To: <452961.rc2452512348@nixpkgs.nixlore.dev>
References: <452961@nixpkgs.nixlore.dev> <452961.rc2452512348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452961#discussion_r2454214987
X-GitHub-Login: carlostome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/agda/override-with-backend.nix b/nixos/tests/agda/override-with-backend.nix
> @@ -0,0 +1,71 @@
> [...]
> +    machine.succeed(
> +        "cp ${hello-world} HelloWorld.agda"
> +    )
> +    machine.succeed("${mainProgram} -l standard-library -i . -c HelloWorld.agda")
> +    # Check execution
> +    assert "Hello World!" in machine.succeed(
> +        "./HelloWorld"
> +    ), "HelloWorld does not run properly"

I'm happy to add these suggestions. I was trying to be consistent with what was already in https://github.com/carlostome/nixpkgs/blob/d56290ec3cb5b490e5a6cb351e3e11b8df874789/nixos/tests/agda/base.nix
