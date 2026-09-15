From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hindsight-api: init at 0.8.4
Date: Tue, 15 Sep 2026 17:59:43 +0000
Message-ID: <544604.rc4018667289@nixpkgs.nixlore.dev>
In-Reply-To: <544604.patch.f2fb02908233@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev> <544604.patch.f2fb02908233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604#discussion_r4018667289
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hindsight-api-slim/default.nix b/pkgs/development/python-modules/hindsight-api-slim/default.nix
> @@ -0,0 +1,221 @@
> [...]
> +  # covered by passthru.tests.
> +  doCheck = false;
> +
> +  passthru.tests = {
> +    import-test = finalAttrs.finalPackage.overrideAttrs {
> +      doCheck = true;
> +      pythonImportsCheck = [ "hindsight_api" ];
> +    };

I don't follow how this doesn't also need the things doCheck is disabled for above. Can we not just do the imports check in the main derivation?
