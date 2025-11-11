From: "justrowingby" <justrowingby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGraalvm: fix native-image on darwin
Date: Tue, 11 Nov 2025 04:23:00 +0000
Message-ID: <448389.rc2512780913@nixpkgs.nixlore.dev>
In-Reply-To: <448389.rc2407941233@nixpkgs.nixlore.dev>
References: <448389@nixpkgs.nixlore.dev> <448389.rc2407941233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448389#discussion_r2512780913
X-GitHub-Login: justrowingby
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

good to know :3
