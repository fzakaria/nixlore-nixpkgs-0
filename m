From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joplin-cli: migrate from nodePackages
Date: Tue, 04 Nov 2025 19:00:51 +0000
Message-ID: <457963.rc2491743047@nixpkgs.nixlore.dev>
In-Reply-To: <457963.patch.d38f06c3215d@nixpkgs.nixlore.dev>
References: <457963@nixpkgs.nixlore.dev> <457963.patch.d38f06c3215d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457963#discussion_r2491743047
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-cli/package.nix b/pkgs/by-name/jo/joplin-cli/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  version = "3.4.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "laurent22";
> +    repo = "joplin";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-nWQa+/UJIjCsK0a5IimqcBnD2hrjUHTVdrzb5QKBevw=";
> +  };

Since the same thing happened with joplin-desktop: There will be a hash mismatch between darwin and linux. See https://github.com/NixOS/nixpkgs/blob/f1c96d14f4e33acbfd4aae9b6eaa5f7da2ef0145/pkgs/by-name/jo/joplin-desktop/package.nix#L59-L62
