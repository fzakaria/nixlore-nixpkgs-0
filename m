From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hoomd-blue: 2.3.4 -> 6.0.0, unbreak
Date: Sat, 13 Dec 2025 22:28:02 +0000
Message-ID: <448353.rc2616566937@nixpkgs.nixlore.dev>
In-Reply-To: <448353.rc2616549189@nixpkgs.nixlore.dev>
References: <448353@nixpkgs.nixlore.dev> <448353.rc2616549189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448353#discussion_r2616566937
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hoomd-blue/default.nix b/pkgs/development/python-modules/hoomd-blue/default.nix
> @@ -1,69 +1,70 @@
> [...]
> -  passthru = {
> -    inherit components mpi;
> +  src = fetchFromGitHub {
> +    owner = "glotzerlab";
> +    repo = "hoomd-blue";
> +    tag = "v${version}";
> +    hash = "sha256-dmDBAJU6FxMQXuMO+nE1yzOY1m6/x43eH3USBQNVu8A=";
> +    fetchSubmodules = true;

I agree that it isn't best practice on their end. What do you propose we do about it? I don't see any vulnerabilities, from a quick look.
