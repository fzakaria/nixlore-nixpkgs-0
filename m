From: "epetousis" <epetousis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Wed, 11 Mar 2026 11:16:54 +0000
Message-ID: <425872.rc2917678315@nixpkgs.nixlore.dev>
In-Reply-To: <425872.patch.247baec32e57@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.patch.247baec32e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2917678315
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/booklore/package.nix b/pkgs/by-name/bo/booklore/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +    mitmCache = gradle.fetchDeps {
> +      inherit (final) pname;
> +      pkg = booklore;
> +      data = ./deps.json;
> +    };
> +
> +    gradleBuildTask = "build";

Is there a particular reason why this was set to `build` instead of leaving it as the default `assemble`? Doing this causes Gradle to run tests even when `doCheck` is set to `false`. I found that the derivation built just fine when I removed this line.
