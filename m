From: "ehrenschwan-gh" <ehrenschwan-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argonaut: init at 2.14.1
Date: Fri, 30 Jan 2026 19:01:21 +0000
Message-ID: <474068.rc2747580307@nixpkgs.nixlore.dev>
In-Reply-To: <474068.rc2744135606@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev> <474068.rc2744135606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068#discussion_r2747580307
X-GitHub-Login: ehrenschwan-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +      command = "HOME=$(mktemp -d) argonaut --version";
> +      inherit (finalAttrs) version;
> +    };
> +  };

I've got this test from the `k9s` package. It appears that this package doesn't t need the custom `$HOME`. I've changed it to the nativeInstallCheckInputs.
