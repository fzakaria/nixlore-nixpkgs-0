From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] schedctl: init at 1.2.1
Date: Wed, 22 Jul 2026 20:55:45 +0000
Message-ID: <518782.rc3633741873@nixpkgs.nixlore.dev>
In-Reply-To: <518782.patch.a63be6657fc2@nixpkgs.nixlore.dev>
References: <518782@nixpkgs.nixlore.dev> <518782.patch.a63be6657fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518782#discussion_r3633741873
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/schedctl/package.nix b/pkgs/by-name/sc/schedctl/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    btrfs-progs
> +    gpgme

It seems this is required for Darwin, too. (Looking at the last nixpkgs-review)
