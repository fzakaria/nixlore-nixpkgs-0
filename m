From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Sun, 10 May 2026 05:43:12 +0000
Message-ID: <514080.rc3214380959@nixpkgs.nixlore.dev>
In-Reply-To: <514080.patch.7afc6c4879b0@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev> <514080.patch.7afc6c4879b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#discussion_r3214380959
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -158,9 +180,20 @@ rec {
> [...]
> +        '';
> +        preInstallCheck = getDeprecatedPhase 2605 "preCheck" "preInstallCheck";
> +        postInstallCheck = getDeprecatedPhase 2605 "postCheck" "postInstallCheck";
> +
>          buildCommand = ''
>            runPhase installPhase
> -          eval "$checkPhase"
> +          runPhase installCheckPhase

It might be a bit nit picky but maybe make a small commit that changes `eval "$checkPhase"` to `runPhase checkPhase` before the currently 2nd commit?
