From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprland: remove git from buildInputs
Date: Wed, 14 Jan 2026 21:35:52 +0000
Message-ID: <480056.rc2692138015@nixpkgs.nixlore.dev>
In-Reply-To: <480056.rc2691913474@nixpkgs.nixlore.dev>
References: <480056@nixpkgs.nixlore.dev> <480056.rc2691913474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480056#discussion_r2692138015
X-GitHub-Login: khaneliman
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

You're right. I thought we were using it in the `commits: ` for the hash but I see it above anyways through the `GIT_COMMIT_HASH` variable
