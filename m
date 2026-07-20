From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.61 -> 1.0.73
Date: Mon, 20 Jul 2026 18:33:41 +0000
Message-ID: <534884.rc3616653860@nixpkgs.nixlore.dev>
In-Reply-To: <534884.rc3543297261@nixpkgs.nixlore.dev>
References: <534884@nixpkgs.nixlore.dev> <534884.rc3543297261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534884#discussion_r3616653860
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-cli/update.sh b/pkgs/by-name/gi/github-copilot-cli/update.sh
> @@ -0,0 +1,26 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash nix-update common-updater-scripts nix jq

I think this is a bad argument:

- Following the lead of other scripts without understanding why they do it is [cargo cult programming](https://en.wikipedia.org/wiki/Cargo_cult_programming).  Either those scripts are actually using `nix-update` and/or `bash`, in which case it's sensible to have them as a dependency, or they're not, in which case the logic of including it because other scripts do is entirely circular.

- `grep` and `sed` might indeed be included by default in the GitHub Actions runner, but that same logic applies to `jq`.  And a key part of the point of Nix is that we know exactly what we're running and we're not dependent on the environment we're running in.
