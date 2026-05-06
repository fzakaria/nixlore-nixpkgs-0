From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Wed, 06 May 2026 21:14:37 +0000
Message-ID: <514080.rc3197538028@nixpkgs.nixlore.dev>
In-Reply-To: <514080.patch.7afc6c4879b0@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev> <514080.patch.7afc6c4879b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#discussion_r3197538028
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -231,8 +271,10 @@ rec {
>          #!${runtimeShell}
>          ${text}
>        '';
> -      checkPhase = ''
> +      derivationArgs.installCheckPhase = ''
> +        runHook preInstallCheck
>          ${stdenv.shellDryRun} "$target"
> +        runHook postIntsallCheck

We should move these changes to subsequent PRs to ensure this PR's full backward compatibility. People might attempt to override `writeShellScript`-constructed packages to append to its `checkPhase`.
