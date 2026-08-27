From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stashcat: init at 6.52.0
Date: Thu, 27 Aug 2026 14:29:06 +0000
Message-ID: <557065.rc3872697051@nixpkgs.nixlore.dev>
In-Reply-To: <557065.patch.c575fb5d8408@nixpkgs.nixlore.dev>
References: <557065@nixpkgs.nixlore.dev> <557065.patch.c575fb5d8408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557065#discussion_r3872697051
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stashcat/update.py b/pkgs/by-name/st/stashcat/update.py
> @@ -0,0 +1,99 @@
> [...]
> +            )
> +
> +
> +def verified_packages() -> bytes:
> +    release = fetch(f"{DIST_URL}/Release")
> +    signature = fetch(f"{DIST_URL}/Release.gpg")
> +    key = fetch(KEY_URL)
> +    verify_release_signature(release, signature, key)

Please add a comment above that this function will execute a exit if it fails
