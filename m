From: "Kynson" <Kynson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] npq: init at 3.19.6
Date: Thu, 13 Aug 2026 01:18:17 +0000
Message-ID: <527855.rc3771619821@nixpkgs.nixlore.dev>
In-Reply-To: <527855.rc3766831453@nixpkgs.nixlore.dev>
References: <527855@nixpkgs.nixlore.dev> <527855.rc3766831453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527855#discussion_r3771619821
X-GitHub-Login: Kynson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npq/package.nix b/pkgs/by-name/np/npq/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  # Skip the original npm build script
> +  dontNpmBuild = true;
> +
> +  # npq uses semantic-release in CI so we need to patch the version in package.json and package-lock.json
> +  postPatch = ''
> +    echo "Patching package.json version to ${finalAttrs.version}..."
> +    sed -i 's/"version": "0.0.0-development"/"version": "${finalAttrs.version}"/' package*.json

Sure
