From: "stefan-bordei" <stefan-bordei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] rke2_1_31: mark as vulnerable due to EOL
Date: Thu, 11 Dec 2025 17:44:36 +0000
Message-ID: <469588.rc2611507300@nixpkgs.nixlore.dev>
In-Reply-To: <469588.patch.679c272e0657@nixpkgs.nixlore.dev>
References: <469588@nixpkgs.nixlore.dev> <469588.patch.679c272e0657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469588#discussion_r2611507300
X-GitHub-Login: stefan-bordei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
> @@ -5,15 +5,19 @@ let
> [...]
> +          ./update-script.sh
> +          "31"
> +        ];
> +      }
> +    ) extraArgs).overrideAttrs
> +      {
> +        meta.knownVulnerabilities = [ "rke2_1_31 has reached end-of-life on 2025-11-11" ];
> +      };

I am wandering if we should just remove it completely, in time this file might get really long if every few months there is a version that is deprecated.

Also, sorry for the questions but is this process done via the update-script or manually? If it is done manually it might be nice to maybe have it automated in the future. What do you think? (not saying it should be done as part of this PR for sure)

The change itself LGTM.
