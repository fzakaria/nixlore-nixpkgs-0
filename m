From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] rke2_1_31: mark as vulnerable due to EOL
Date: Fri, 12 Dec 2025 08:01:21 +0000
Message-ID: <469588.rc2613298789@nixpkgs.nixlore.dev>
In-Reply-To: <469588.rc2611507300@nixpkgs.nixlore.dev>
References: <469588@nixpkgs.nixlore.dev> <469588.rc2611507300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469588#discussion_r2613298789
X-GitHub-Login: rorosen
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

Note that this targets the `release-25.11` branch, this is why the package isn't removed (it's removed on master though). The file won't get long because the branch will be deprecate in ~6 months.

For now this is a manual process. The update script is for now only used to update existing packages, but I agree, we could let the update script do more things in the future.
