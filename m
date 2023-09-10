From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Sun, 10 Sep 2023 12:09:46 +0000
Message-ID: <254299.rc1320758021@nixpkgs.nixlore.dev>
In-Reply-To: <254299.rc1320729447@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.rc1320729447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1320758021
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/obj2voxel/default.nix b/pkgs/tools/graphics/obj2voxel/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
> +      GIT_CONFIG_VALUE_0 = "git@github.com:";
> +    }
> +  );
> +
> +  patches = [
> +    # pull missing definitions (https://github.com/Eisenwave/voxel-io/pull/3)
> +    ./stdlib-defs.patch

@nagy If I figure out a clean way to apply an external patch to a subdirectory of the source tree, I would actually prefer getting it from the PR. This would avoid duplicated effort since the build errors on aarch64-darwin I see through ofborg should also be pushed upstream.
