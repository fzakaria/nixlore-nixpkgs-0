From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: switch to extendMkDerivation
Date: Thu, 09 Jul 2026 08:10:13 +0000
Message-ID: <539137.rc3549988737@nixpkgs.nixlore.dev>
In-Reply-To: <539137.patch.dc0d2a1aaa58@nixpkgs.nixlore.dev>
References: <539137@nixpkgs.nixlore.dev> <539137.patch.dc0d2a1aaa58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539137#discussion_r3549988737
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-app/default.nix b/pkgs/development/ruby-modules/bundler-app/default.nix
> @@ -1,66 +1,105 @@
> [...]
> +      allowSubstitutes ? false,
> +      installManpages ? true,
> +      meta ? { },
> +      nativeBuildInputs ? [ ],
> +      buildInputs ? [ ],
> +      gemConfig ? null,
> +      passthru ? { },
> +      ...

Adding an ellipsis might not be a good idea.
Instead, we could pass `derivationArgs` like `buildEnv` and `writeTextFile` does.

You don't have to change the (`buildEnv`'s) `postBuild` to move the build process to `installPhase` -- the result derivation will take `derivationArgs.postInstall` as `postInstall` and `derivationArgs.postBuild` as `postBuild`.
