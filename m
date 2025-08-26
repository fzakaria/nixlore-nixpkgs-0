From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygls: pin at 1.3.1, init at 2.0.0a1
Date: Tue, 26 Aug 2025 14:02:50 +0000
Message-ID: <436449.rc2301110670@nixpkgs.nixlore.dev>
In-Reply-To: <436449.patch.09215d73515b@nixpkgs.nixlore.dev>
References: <436449@nixpkgs.nixlore.dev> <436449.patch.09215d73515b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436449#discussion_r2301110670
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
> @@ -36,7 +36,16 @@ buildPythonPackage rec {
>    ];
>  
>    propagatedBuildInputs = [
> -    lsprotocol
> +    (lsprotocol.overridePythonAttrs (old: {

You will also have to add a thing for the update script to not try to update this version of the package. Version regex ensuring 1.x, probably.
