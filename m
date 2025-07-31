From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: add support for removing target config
Date: Thu, 31 Jul 2025 16:29:36 +0000
Message-ID: <429770.c3140594907@nixpkgs.nixlore.dev>
In-Reply-To: <429770@nixpkgs.nixlore.dev>
References: <429770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429770#issuecomment-3140594907
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'd stopped using mix2nix in favor of deps_nix, which uses the application config properly in the calls to buildMix. I don't love that Elixir uses application-level config for dep compile-time config, but would it be better to fix mix2nix by doing something similar? As-is, with mix2nix how do you override config for deps that require you to do so?

## deps_nix

```elixir
      aws_rds_castore =
        let
          version = "1.2.2";
          drv = buildMix {
            inherit version;
            name = "aws_rds_castore";
            appConfigPath = ./config;

            src = fetchHex {
              inherit version;
              pkg = "aws_rds_castore";
              sha256 = "26cecf26ab1eeb78bdb2b78222f8ccef351940c149a256b25e89f7503c745c09";
            };
          };
        in
        drv;
```

## mix2nix

```elixir
    aws_rds_castore = buildMix rec {
      name = "aws_rds_castore";
      version = "1.2.2";

      src = fetchHex {
        pkg = "aws_rds_castore";
        version = "${version}";
        sha256 = "26cecf26ab1eeb78bdb2b78222f8ccef351940c149a256b25e89f7503c745c09";
      };

      beamDeps = [];
    };
```

I don't have an issue with this PR per-se, just wondering if it's the right place to address the root problem.
