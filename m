From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfctl: init at 0.16.5
Date: Thu, 06 Nov 2025 15:18:54 +0000
Message-ID: <447549.rc2499404851@nixpkgs.nixlore.dev>
In-Reply-To: <447549.patch.483f6dc0d811@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev> <447549.patch.483f6dc0d811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549#discussion_r2499404851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tfctl/package.nix b/pkgs/by-name/tf/tfctl/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  installShellFiles,
> +  kubectl,
> +  writeScript,
> +}:
> +let
> +  commitHash = "a53488094851773978301511922c2ced1397cdf9"; # matches tag release
> +  shortCommitHash = builtins.substring 0 8 commitHash;
> +in

I would not recommend this and rather just replace the buildsha with the tag ref or some dummy value to make auto updates easier.
