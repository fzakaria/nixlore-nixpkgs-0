From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml: Enable tests for the ocaml compilers
Date: Wed, 21 Jan 2026 12:07:14 +0000
Message-ID: <479795.rc2712284226@nixpkgs.nixlore.dev>
In-Reply-To: <479795.rc2707983399@nixpkgs.nixlore.dev>
References: <479795@nixpkgs.nixlore.dev> <479795.rc2707983399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479795#discussion_r2712284226
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
> @@ -31,6 +32,7 @@ in
>    unsafeStringSupport ? false,
>    framePointerSupport ? false,
>    noNakedPointers ? false,
> +  ocamltest ? true,

You cannot run the tests at all unless you build ocamltest. So there is never a case when you want {ocamltest = false; doCheck = true; }, but I thought the reverse might be true.

I chatted with some ocaml devs, they think there there is no reason to build ocamltest unless you were going to run the internal test suite. I've simplified this code like you suggested.
