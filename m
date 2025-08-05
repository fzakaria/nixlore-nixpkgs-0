From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Tue, 05 Aug 2025 15:26:59 +0000
Message-ID: <427460.rc2254694098@nixpkgs.nixlore.dev>
In-Reply-To: <427460.patch.a7b3b2584a7b@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev> <427460.patch.a7b3b2584a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#discussion_r2254694098
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -75,6 +75,23 @@ let
> [...]
> +                  language = "nix";
> +                  command = [ (pkgs.lib.getExe pkgs.nixfmt) ];
> +                };
> +              }
> +            }"
> +          ];
> +          includes = [ "*.md" ];
> +        };

I have an irrational preference to use `let ... in` blocks instead of mixing languages in an interpolated string. Like this:

```suggestion
        settings.formatter.markdown-code-runner = {
          command = pkgs.lib.getExe pkgs.markdown-code-runner;
          options =
            let
              mcrToml = pkgs.writers.writeTOML "markdown-code-runner-config" {
                presets.nixfmt = {
                  language = "nix";
                  command = [ (pkgs.lib.getExe pkgs.nixfmt) ];
                };
              };
            in
            [ "--config=${mcrToml}" ];
          includes = [ "*.md" ];
        };
```

This is particularly ironic on a PR about formatting languages inside of string interpolations.
