From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Tue, 12 Sep 2023 05:30:23 +0000
Message-ID: <254299.rc1322407488@nixpkgs.nixlore.dev>
In-Reply-To: <254299.rc1320729447@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.rc1320729447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1322407488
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

I moved most patches to corresponding upstream PRs (https://github.com/Eisenwave/voxel-io/pull/4, https://github.com/Eisenwave/voxel-io/pull/3) and switched to `fetchpatch`. The remaining patch is specific to `1.3.4` as the upstream head already fixed it.
