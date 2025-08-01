From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/k3s: fix undefined variable error
Date: Fri, 01 Aug 2025 19:35:23 +0000
Message-ID: <425690.rc2248735572@nixpkgs.nixlore.dev>
In-Reply-To: <425690.patch.07a94c65fd97@nixpkgs.nixlore.dev>
References: <425690@nixpkgs.nixlore.dev> <425690.patch.07a94c65fd97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425690#discussion_r2248735572
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/auto-deploy-charts.nix b/nixos/tests/k3s/auto-deploy-charts.nix
> @@ -78,6 +78,10 @@ import ../make-test-python.nix (
>              disabled = testChart // {
>                enable = false;
>              };
> +            # chart with values set via YAML file
> +            values-file = testChart // {
> +              values = ./k3s-test-chart-values.yaml;

```suggestion
              # Fix-Me: Remove unsafeDiscardStringContext workaround when
              #         Nix can convert a nix store string to a path
              #         https://github.com/NixOS/nix/issues/12407
              values = /. + builtins.unsafeDiscardStringContext (builtins.toFile "k3s-test-chart-values.yaml" ''
                runCommand: "echo 'Hello, file!'"
                image:
                  repository: test.local/test
                  tag: local
              '');
```

Not the solution I was hoping for. But at least the test will be self-contained in a single file.

Thanks @yajo for report https://github.com/NixOS/nix/issues/12407

Reminder: If/When applying this suggestion, remember to rebase to master, it's been 2 weeks.
