From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.11] nixos/tandoor-recipes: fix database leak when serving media
Date: Sun, 18 Jan 2026 22:22:55 +0000
Message-ID: <481140.rc2702772419@nixpkgs.nixlore.dev>
In-Reply-To: <481140.patch.62aa4348c1ab@nixpkgs.nixlore.dev>
References: <481140@nixpkgs.nixlore.dev> <481140.patch.62aa4348c1ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481140#discussion_r2702772419
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tandoor-recipes-media.nix b/nixos/tests/tandoor-recipes-media.nix
> @@ -0,0 +1,91 @@
> [...]
> +      # should **not** get served, resulting in a 404. Previously the
> +      # database was located in the media folder. Therefore serving the media
> +      # folder would expose the database. See #338339.
> +      wait_for_tandoor()
> +      machine.succeed(f"curl --head {db_path} | grep \"HTTP/1.1 404 Not Found\"")
> +
> +
> +      # Switch to NixOS 24.11 to check if the setup still functions the same

```suggestion
      # Switch to NixOS 25.11 to check if the setup still functions the same
```
