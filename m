From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaraco-path: unbreak on darwin
Date: Tue, 24 Nov 2026 02:19:22 +0000
Message-ID: <585954.rc4674686498@nixpkgs.nixlore.dev>
In-Reply-To: <585954.rc4655981245@nixpkgs.nixlore.dev>
References: <585954@nixpkgs.nixlore.dev> <585954.rc4655981245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585954#discussion_r4674686498
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco-path/default.nix b/pkgs/development/python-modules/jaraco-path/default.nix
> @@ -21,16 +22,31 @@ buildPythonPackage rec {
> [...]
> +  pythonImportsCheck = [
> +    "jaraco.path"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "Foundation" ];
> +
> +  # Upstream requires the `pyobjc` umbrella package on Darwin, which nixpkgs
> +  # does not package. jaraco.path only uses Foundation, provided by
> +  # `pyobjc-framework-Cocoa`, so drop the `pyobjc` requirement.

https://github.com/jaraco/jaraco.path/pull/10
