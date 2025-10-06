From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGraalvm: fix native-image on darwin
Date: Mon, 06 Oct 2025 18:44:33 +0000
Message-ID: <448389.rc2407941233@nixpkgs.nixlore.dev>
In-Reply-To: <448389.patch.006ab01d64a7@nixpkgs.nixlore.dev>
References: <448389@nixpkgs.nixlore.dev> <448389.patch.006ab01d64a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448389#discussion_r2407941233
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
> @@ -161,7 +161,12 @@ let
> [...]
>            ];
> -          preservedNixVariablesAsFlags = (map (f: "--add-flags '${f}'") preservedNixVariables);
> +          checkToolchainFlags =
> +            [ ]
> +            ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +              "-H:+UnlockExperimentalVMOptions"
> +              "-H:-CheckToolchain"
> +            ];

non-blocking: you can toss this first `[ ]` since `lib.optionals` returns a list.

```suggestion
          checkToolchainFlags = lib.optionals stdenv.hostPlatform.isDarwin [
              "-H:+UnlockExperimentalVMOptions"
              "-H:-CheckToolchain"
            ];
```
