From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docling-parse: mark as broken
Date: Mon, 20 Oct 2025 22:47:40 +0000
Message-ID: <453902.rc2446298200@nixpkgs.nixlore.dev>
In-Reply-To: <453902.rc2446199215@nixpkgs.nixlore.dev>
References: <453902@nixpkgs.nixlore.dev> <453902.rc2446199215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453902#discussion_r2446298200
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
> @@ -102,5 +102,8 @@ buildPythonPackage rec {
>      homepage = "https://github.com/DS4SD/docling-parse";
>      license = lib.licenses.mit;
>      maintainers = [ ];
> +    # error: no matching conversion for functional-style cast from 'bool' to 'nlohmann::basic_json<>'
> +    # See https://github.com/docling-project/docling-parse/issues/172 for context

I guess we would have to patch `nlohmann_json` [as such](https://github.com/nlohmann/json/issues/4864#issuecomment-3177858411).
But I don't have the time for this right now. Let's mark it as broken for now.
