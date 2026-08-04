From: "vncsb" <vncsb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pythonMetadataCheckHook: init
Date: Tue, 04 Aug 2026 02:26:00 +0000
Message-ID: <532778.c5173891666@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778#issuecomment-5173891666
X-GitHub-Login: vncsb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dotlambda 
When building [netexec](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ne/netexec/package.nix), Im getting this error on `pythonMetadataCheckPhase` of the [bloodhound-py](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/bloodhound-py/default.nix) dependency. 

> importlib.metadata.PackageNotFoundError: No package metadata was found for bloodhound-py

I believe this is due to a wrong pname but the error does not happen when building only `bloodhound-py`. `netexec` uses `buildPythonApplication` and `bloodhound-py` has `doCheck = false`, is this behavior expected? If yes, could you give me some guidance on how to fix the pname seeing that a package with the pname that would match the metadata ([bloodhound](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/bl/bloodhound/package.nix)) already exists?
