From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Mon, 11 May 2026 19:02:28 +0000
Message-ID: <514080.rc3221432617@nixpkgs.nixlore.dev>
In-Reply-To: <514080.rc3214788577@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev> <514080.rc3214788577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#discussion_r3221432617
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -160,7 +160,7 @@ rec {
>  
>          buildCommand = ''
>            runPhase installPhase
> -          eval "$checkPhase"
> +          runPhase "$checkPhase"

Oops! Now I know why all the tests build successfully even with this error -- it is overwritten by the next commit.
