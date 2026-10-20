From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: run pre/post hooks automatically
Date: Tue, 20 Oct 2026 10:37:30 +0000
Message-ID: <570194.rc4324030079@nixpkgs.nixlore.dev>
In-Reply-To: <570194.rc4308848859@nixpkgs.nixlore.dev>
References: <570194@nixpkgs.nixlore.dev> <570194.rc4308848859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570194#discussion_r4324030079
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

I don't understand what is the purpose of this override (`preBuild` is no-op by default, and I don't really see reason to prevent customization), but let's keep exact semantics as before, and maybe clean it up later.
