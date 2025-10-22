From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] agda: parameterize agda infrastructure by Agda executable name
Date: Wed, 22 Oct 2025 15:33:04 +0000
Message-ID: <452961.rc2452512348@nixpkgs.nixlore.dev>
In-Reply-To: <452961.patch.55ac814fa917@nixpkgs.nixlore.dev>
References: <452961@nixpkgs.nixlore.dev> <452961.patch.55ac814fa917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452961#discussion_r2452512348
X-GitHub-Login: philiptaron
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

Let's print what it _did_ output:

```suggestion
    text = machine.succeed("./HelloWorld")
    assert "Hello World!" in text, f"HelloWorld does not run properly: output was {text}"
```
