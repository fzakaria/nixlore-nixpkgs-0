From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add a shebang to the stats comparison script
Date: Thu, 28 Aug 2025 12:53:40 +0000
Message-ID: <437697.rc2307327852@nixpkgs.nixlore.dev>
In-Reply-To: <437697.rc2305480114@nixpkgs.nixlore.dev>
References: <437697@nixpkgs.nixlore.dev> <437697.rc2305480114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437697#discussion_r2307327852
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
> @@ -1,3 +1,6 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i "python3 -I" -p "python3.withPackages(ps: with ps; [ numpy pandas scipy ])"

I think it's the expression that Silvan suggested in https://github.com/NixOS/nixpkgs/issues/425551:

```
#!/usr/bin/env nix-shell
#!nix-shell -i "python3 -I" --expr 'with import ../.. {}; with pkgs; mkShellNoCC { packages = [ python3.withPackages(ps: with ps; [ numpy pandas scipy ]) ] }'
```

Likely can be golfed substantially.
