From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-matter-server: bundle dashboard
Date: Sat, 04 Oct 2025 12:16:00 +0000
Message-ID: <446981.rc2403942659@nixpkgs.nixlore.dev>
In-Reply-To: <446981.rc2387900990@nixpkgs.nixlore.dev>
References: <446981@nixpkgs.nixlore.dev> <446981.rc2387900990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446981#discussion_r2403942659
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
> @@ -52,83 +62,132 @@ let
> [...]
> -}
> +    buildNpmPackage {
> +      pname = "python-matter-server-dashboard";
> +      inherit src version;
> +
> +      npmDepsHash = "sha256-IgI1H3VlTq66duplVQqL67SpgxPF2MOowDn+ICMXCik=";
> +
> +      prePatch = ''

Needed to revert this change because npm install happens during the patch phase, therefore we must cd into dashboard prior to that.
