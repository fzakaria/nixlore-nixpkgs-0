From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Tue, 16 Dec 2025 12:53:07 +0000
Message-ID: <470777.rc2623168102@nixpkgs.nixlore.dev>
In-Reply-To: <470777.rc2620801760@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.rc2620801760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2623168102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grammalecte/default.nix b/pkgs/development/python-modules/grammalecte/default.nix
> @@ -32,6 +32,8 @@ buildPythonPackage rec {
>      description = "Open source grammar and typographic corrector for the French language";
>      homepage = "https://grammalecte.net";
>      license = lib.licenses.gpl3Only;
> +    # https no longer works -- certs expired
> +    insecure = true;

> I could say that `https` doesn't work there. WDYT?

It is not great and we have some cases of software only available via http but I would accept it as a removal reason.

> Happy to drop it, just seems a bit of a shame since someone went through the effort of packaging it and it looks like it's actively maintained aside from this https thing

That sometimes happens, just the natural way of things that eventually some things are no longer required.
The website is not maintained and we have no half way secure way of consuming the software.
