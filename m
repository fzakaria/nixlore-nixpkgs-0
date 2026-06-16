From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.deap: migrate to pyproject, enable __structuredAttrs, use finalAttrs, 1.4.3 -> 1.4.4
Date: Tue, 16 Jun 2026 20:46:53 +0000
Message-ID: <532326.rc3423933831@nixpkgs.nixlore.dev>
In-Reply-To: <532326.patch.7b33a17b224f@nixpkgs.nixlore.dev>
References: <532326@nixpkgs.nixlore.dev> <532326.patch.7b33a17b224f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532326#discussion_r3423933831
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deap/default.nix b/pkgs/development/python-modules/deap/default.nix
> @@ -2,25 +2,33 @@
> [...]
> +  pyproject = true;
> +
> +  __structuredAttrs = true;
>  
>    src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-fJcIj7BYNb3CVb7EdcsOd43itD5Ey++/K81lWu7IZf0=";
> +    inherit (finalAttrs) pname version;

Let’s not inherit `pname`. See #277994
