From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metaphlan: init at 4.2.4
Date: Fri, 27 Mar 2026 14:30:33 +0000
Message-ID: <504118.rc3001344833@nixpkgs.nixlore.dev>
In-Reply-To: <504118.patch.491f91291474@nixpkgs.nixlore.dev>
References: <504118@nixpkgs.nixlore.dev> <504118.patch.491f91291474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504118#discussion_r3001344833
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metaphlan/package.nix b/pkgs/by-name/me/metaphlan/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  lib,
> +  pkgs,
> +}:
> +
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "metaphlan";
> +  version = "4.2.4";
> +  pyproject = true;

Given the PR description, `metaphlan --install` attempts to download into the installed package location, which will fail in Nix due to `/nix/store` being read-only. Consider wrapping the `metaphlan` executable (e.g., via a `postInstall` + `makeWrapper`/`wrapProgram`) to set a writable default DB location (XDG cache/data dir) or patch the install logic to default to a writable path unless `--bowtie2db` is provided. This prevents a common out-of-the-box failure mode.
