From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.wandb: 0.25.0 -> 0.25.1
Date: Mon, 23 Mar 2026 22:48:37 +0000
Message-ID: <501733.rc2978045850@nixpkgs.nixlore.dev>
In-Reply-To: <501733.patch.883d5e9f7542@nixpkgs.nixlore.dev>
References: <501733@nixpkgs.nixlore.dev> <501733.patch.883d5e9f7542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501733#discussion_r2978045850
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -162,6 +163,13 @@ buildPythonPackage (finalAttrs: {
>      (replaceVars ./hardcode-git-path.patch {
>        git = lib.getExe gitMinimal;
>      })
> +
> +    # https://github.com/wandb/wandb/pull/11552
> +    (fetchpatch {
> +      name = "add-protobuf-7-compatibility";
> +      url = "https://github.com/wandb/wandb/commit/4ef09f3dd1ee408eb9194ea8b7feea2b1128839c.patch";

:+1: PR has been merged to master.
