From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stats: refactor build to data-driven Nix functions
Date: Mon, 24 Aug 2026 13:13:43 +0000
Message-ID: <542371.rc3843768042@nixpkgs.nixlore.dev>
In-Reply-To: <542371.rc3839853369@nixpkgs.nixlore.dev>
References: <542371@nixpkgs.nixlore.dev> <542371.rc3839853369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542371#discussion_r3843768042
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -69,10 +109,83 @@ let
> [...]
> +    }:
> +    ''
> +      actool \
> +        --compile "${destDir}" \
> +        --platform macosx \
> +        --minimum-deployment-target 14.0 \
> +        ${lib.optionalString (appIcon != null) "--app-icon ${appIcon}"} \
> +        --output-partial-info-plist /dev/null \

Addressed in a2b852608606. The build now copies and substitutes upstream's plist, merges actool's partial plist with `re-plistbuddy`, and removes `SMPrivilegedExecutables`. The final plist retains `NSAppleEventsUsageDescription`, reports version 3.0.13/build 835, and has no privileged-helper entry.
