From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: switch to extendMkDerivation
Date: Tue, 14 Jul 2026 00:11:56 +0000
Message-ID: <539137.rc3575173398@nixpkgs.nixlore.dev>
In-Reply-To: <539137.rc3549988737@nixpkgs.nixlore.dev>
References: <539137@nixpkgs.nixlore.dev> <539137.rc3549988737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539137#discussion_r3575173398
X-GitHub-Login: nicknovitski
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

I wasn't intending to change the effect of postBuild in this PR; i thought that was handled by including it in `excludeDrvArgNames` [here](https://github.com/NixOS/nixpkgs/pull/539137/changes#diff-c206dbcbf518a34d122a6d436e89c58d582c4ff795472157078cf187268e9b16R32).
