From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-bug: enable package tests
Date: Tue, 16 Dec 2025 08:43:23 +0000
Message-ID: <471272.rc2622332632@nixpkgs.nixlore.dev>
In-Reply-To: <471272.rc2622317060@nixpkgs.nixlore.dev>
References: <471272@nixpkgs.nixlore.dev> <471272.rc2622317060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471272#discussion_r2622332632
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-bug/package.nix b/pkgs/by-name/gi/git-bug/package.nix
> @@ -20,7 +21,24 @@ buildGoModule rec {
> [...]
> +        "TestValidateUsername/existing_username"
> +        "TestValidateUsername/existing_username_with_bad_case"
> +        "TestValidateUsername/non_existing_username"
> +        "TestValidateProject/public_project"
> +      ];
> +    in
> +    [
> +      "-skip=^${builtins.concatStringsSep "$|^" integrationTests}$"

good to know, thanks!
