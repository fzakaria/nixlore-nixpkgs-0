From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Add administration wrapper
Date: Mon, 20 Jul 2026 13:37:55 +0000
Message-ID: <543621.rc3614687029@nixpkgs.nixlore.dev>
In-Reply-To: <543621.rc3614440856@nixpkgs.nixlore.dev>
References: <543621@nixpkgs.nixlore.dev> <543621.rc3614440856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543621#discussion_r3614687029
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -34,6 +39,18 @@ in
> [...]
> +        type = bool;
> +        default = true;
> +        example = false;
> +        description = ''
> +          Add a wrapped Navidrome to PATH for CLI admin tasks.
> +          This wrapped Navidrome will be called "navidrome-service".
> +
> +          NOTE: This will not have the EnvironmentFile applied.

We could try to, but it wouldn't be very reliable since such files are often `0400` permissions holding secrets for the navidrome user.
