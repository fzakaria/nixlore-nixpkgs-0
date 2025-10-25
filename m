From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: remove broken run-program test
Date: Sat, 25 Oct 2025 17:10:12 +0000
Message-ID: <455569.rc2462953604@nixpkgs.nixlore.dev>
In-Reply-To: <455569.rc2462950169@nixpkgs.nixlore.dev>
References: <455569@nixpkgs.nixlore.dev> <455569.rc2462950169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455569#discussion_r2462953604
X-GitHub-Login: seh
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

Oh, I fell prey to the _keyhole problem_, only being able to see the tiny portion of the file that you had changed. I apologize for having misunderstood the context.
