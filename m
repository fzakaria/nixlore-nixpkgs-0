From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprland: remove git from buildInputs
Date: Wed, 14 Jan 2026 21:29:42 +0000
Message-ID: <480056.rc2692116208@nixpkgs.nixlore.dev>
In-Reply-To: <480056.rc2691913474@nixpkgs.nixlore.dev>
References: <480056@nixpkgs.nixlore.dev> <480056.rc2691913474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480056#discussion_r2692116208
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
> @@ -104,17 +103,22 @@ customStdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    # variables used by CMake, and shown in `hyprctl version`
>    env = {
>      GIT_BRANCH = info.branch;
> -    GIT_COMMITS = info.commit_hash;
> +    # The amount of commits altogether. Not really worth getting that info from
> +    # GitHub's API, so we set a dummy value.
> +    GIT_COMMITS = "-1";

Previously we were setting the commit hash as `GIT_COMMITS` even though that's wrong. Setting -1 is fine as it's not necessary to check the number of commits up to the current one.

Most variables there aside from commit hash aren't really needed, but we set them for easier info viewing.
