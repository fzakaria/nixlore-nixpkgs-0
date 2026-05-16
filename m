From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: improve and refactor for better understanding
Date: Sat, 16 May 2026 12:06:14 +0000
Message-ID: <520875.rc3252774716@nixpkgs.nixlore.dev>
In-Reply-To: <520875.r4303618782@nixpkgs.nixlore.dev>
References: <520875@nixpkgs.nixlore.dev> <520875.r4303618782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520875#discussion_r3252774716
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner/podman-runner/job-images.nix b/nixos/tests/gitlab/runner/podman-runner/job-images.nix
> @@ -0,0 +1,263 @@
> [...]
> +      innerFull = builder (attrs // { includeStorePaths = true; });
> +      res = inner.overrideAttrs (
> +        f: p: {
> +          # Some special attributes for separate inspection.
> +          passthru = {
> +            buildFull = innerFull;
> +            profileScript = initScripts.profile;
> +            entrypointScript = initScripts.entrypointScript;

`initScripts.entrypointScript` is undefined — `scripts/init.nix` exports its attribute as `entrypoint` (see line 124 of `init.nix`: `inherit entrypoint profile;`). This passthru access will throw on evaluation when `buildFull`/passthru is consumed. It should reference `initScripts.entrypoint` instead.
