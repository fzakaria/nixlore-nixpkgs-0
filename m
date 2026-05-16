From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: improve and refactor for better understanding
Date: Sat, 16 May 2026 12:06:15 +0000
Message-ID: <520875.rc3252774726@nixpkgs.nixlore.dev>
In-Reply-To: <520875.r4303618782@nixpkgs.nixlore.dev>
References: <520875@nixpkgs.nixlore.dev> <520875.r4303618782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520875#discussion_r3252774726
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner/podman-runner/files/default.nix b/nixos/tests/gitlab/runner/podman-runner/files/default.nix
> @@ -30,17 +13,10 @@ let
> [...]
> -    text = ''
> -      accept-flake-config = true
> -      experimental-features = nix-command flakes
> -      max-jobs = auto
> -    '';
> -  };
> +  nixImage = mkDrv "nix-image-files" ./nix-image;
> +  alpineImage = mkDrv "alpine-image-files" ./alpine-image;

`files.alpineImage = mkDrv "alpine-image-files" ./alpine-image;` references a directory `./alpine-image` that does not appear to be added in this PR (no diffs for files under `files/alpine-image/`). If the directory does not exist this will fail to evaluate. Either add the directory contents or remove this entry (the alpine job image was removed in `default.nix`).
