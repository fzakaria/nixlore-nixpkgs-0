From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cryptpad: 2025.6.0 -> 2025.9.0
Date: Tue, 11 Nov 2025 09:54:47 +0000
Message-ID: <460298.rc2513566580@nixpkgs.nixlore.dev>
In-Reply-To: <460298.rc2513080686@nixpkgs.nixlore.dev>
References: <460298@nixpkgs.nixlore.dev> <460298.rc2513080686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460298#discussion_r2513566580
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -11,10 +11,16 @@
> [...]
>    rdfind,
>    unzip,
> +  # Cryptpad supports multiple versions of onlyoffice
> +  # The first version supported in nixpkgs came with v7 installed so no docment have been
> +  # created with an older version and we don't need anything earlier
> +  # The old versions are only needed until all files have been opened with a newer version
> +  # available
> +  oldest_needed_version ? "v7",

My rationale is that someone migrating from a non-nixos system might need them, and we have them, so it doesn't hurt to keep them (as long as the versions don't change... But actually even if they do I believe that conversion from old systems should work, so it's not that much of a problem, and recent releases only seem to update the v8 version so I assume it's going to be stable for a while)
Otoh there really isn't much benefit so I'd remove them if install-onlyoffices.sh requires another update to the install script for them.

(Also, I wasn't sure if this was appropriate at the time, I only got this reply https://github.com/cryptpad/cryptpad/pull/2097#issuecomment-3510066218 a bit later)

If you prefer to remove them now I can do that, I don't care much either way
