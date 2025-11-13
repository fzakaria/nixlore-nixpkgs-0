From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS AMIs: send whole host public keys
Date: Thu, 13 Nov 2025 11:41:51 +0000
Message-ID: <442408.rc2523139189@nixpkgs.nixlore.dev>
In-Reply-To: <442408.patch.814676357432@nixpkgs.nixlore.dev>
References: <442408@nixpkgs.nixlore.dev> <442408.patch.814676357432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442408#discussion_r2523139189
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
> @@ -0,0 +1,266 @@
> [...]
> +        """Create fake EC2 metadata directory structure with mock data"""
> +        metadata_dir = os.path.join(temp_dir.name, "ec2-metadata")
> +
> +        # Create directory structure
> +        os.makedirs(os.path.join(metadata_dir, "1.0", "meta-data", "public-keys", "0"), exist_ok=True)
> +        os.makedirs(os.path.join(metadata_dir, "latest", "api"), exist_ok=True)
> +
> +        # IMDS v1 endpoints (what fetch-ec2-metadata.sh actually fetches)

You're confusing concepts here.   IMDSv1 has to do with the authentication mechanism; not with the `1.0` uri.    IMDSv2 also has the 1.0 endpoints.  it just doesn't allow you to access the URI without a token.

We dont' support IMDSv1 in the NixOS images at all anymore
