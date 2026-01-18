From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.11] nixos/tandoor-recipes: fix database leak when serving media
Date: Sun, 18 Jan 2026 22:23:26 +0000
Message-ID: <481140.rc2702772725@nixpkgs.nixlore.dev>
In-Reply-To: <481140.rc2702772527@nixpkgs.nixlore.dev>
References: <481140@nixpkgs.nixlore.dev> <481140.rc2702772527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481140#discussion_r2702772725
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tandoor-recipes-media.nix b/nixos/tests/tandoor-recipes-media.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +      # With the old setup the media folder should contain the database.
> +      # Subsequently it should get served, resulting in a 200.
> +      wait_for_tandoor()
> +      machine.succeed(f"curl --head {db_path} | grep \"HTTP/1.1 200 OK\"")
> +
> +
> +      # Switch to NixOS 24.11 with the MEDIA_ROOT already set to

I believe both of these should be 25.11, since the stateVersion listed at the top of the file for both is 25.11.
