From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: run pre/post hooks automatically
Date: Tue, 20 Oct 2026 10:35:42 +0000
Message-ID: <570194.rc4324016481@nixpkgs.nixlore.dev>
In-Reply-To: <570194.rc4308848859@nixpkgs.nixlore.dev>
References: <570194@nixpkgs.nixlore.dev> <570194.rc4308848859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570194#discussion_r4324016481
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
> @@ -112,9 +112,13 @@ buildPythonPackage rec {
>      # overridePythonAttrs is not available in finalAttrs.finalPackage
>      pytest = granian.overridePythonAttrs {
>        pname = "granian-with-check-phase";
> +
> +      preHook = ''
> +        runHookDone[preBuild]=1
> +      '';

https://github.com/NixOS/nixpkgs/pull/576327/changes#diff-80d74c1639d1bfc1991dda3332c6c5688168c3a52d0646fc4b2f446be181d10fR115-R116
