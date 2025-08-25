From: "Ezjfc" <Ezjfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Mon, 25 Aug 2025 16:44:19 +0000
Message-ID: <436806.rc2298595865@nixpkgs.nixlore.dev>
In-Reply-To: <436806.rc2298530334@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev> <436806.rc2298530334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#discussion_r2298595865
X-GitHub-Login: Ezjfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animdustry/package.nix b/pkgs/by-name/an/animdustry/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  };
> +
> +  fauLock = builtins.fromJSON (builtins.readFile ./fau-lock.json);
> +  partialLock = builtins.fromJSON (builtins.readFile ./package-lock-partial.json);
> +  lockFile = writeText "package-lock.json" (builtins.toJSON {
> +    depends = fauLock.depends ++ partialLock.depends;
> +  });
> +in

The `fau` source code and its dependencies are required when building `animdustry`:
https://github.com/NixOS/nixpkgs/blob/dde1ed711b06e7290dcb6ac721ea43f4f99a61e5/pkgs/by-name/an/animdustry/package.nix#L75-L76

If this suggestion is to make the code cleaner, it might not be worth it.
