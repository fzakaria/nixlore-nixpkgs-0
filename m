From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Sun, 30 Nov 2025 10:25:52 +0000
Message-ID: <458884.rc2573569707@nixpkgs.nixlore.dev>
In-Reply-To: <458884.rc2565802727@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.rc2565802727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2573569707
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.nix b/nixos/modules/services/networking/nextcloud-spreed-signaling.nix
> @@ -0,0 +1,515 @@
> [...]
> +        inherit name path nullable;
> +        description = value;
> +      })
> +    ) { } options;
> +
> +  # backends are declared alongside other config groups,
> +  # so we need to make sure users don't accidentally override their configs
> +  illegalBackendNames = [

Backend names are user-defined / arbitrary. If you have multiple Nextcloud instances, you could have e.g. "nextcloud-personal", "nextcloud-work", "peters-nextcloud", or even one that doesn't have the word "nextcloud" in it at all.
