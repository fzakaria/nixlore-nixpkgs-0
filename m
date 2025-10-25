From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: remove broken run-program test
Date: Sat, 25 Oct 2025 17:08:51 +0000
Message-ID: <455569.rc2462953088@nixpkgs.nixlore.dev>
In-Reply-To: <455569.rc2462950169@nixpkgs.nixlore.dev>
References: <455569@nixpkgs.nixlore.dev> <455569.rc2462950169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455569#discussion_r2462953088
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
> @@ -152,6 +152,23 @@ stdenv.mkDerivation (self: {
>        # Fail intermittently
>        "gc.impure.lisp"
>        "threads.pure.lisp"
> +    ]
> +    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [

I cherry-picked this fix from the original patch which fixed it on 24.05 , see https://github.com/NixOS/nixpkgs/pull/361072 .
