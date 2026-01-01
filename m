From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptolyzer: 1.0.0 -> 1.0.2
Date: Thu, 01 Jan 2026 14:08:45 +0000
Message-ID: <475731.rc2656382572@nixpkgs.nixlore.dev>
In-Reply-To: <475731.rc2656073547@nixpkgs.nixlore.dev>
References: <475731@nixpkgs.nixlore.dev> <475731.rc2656073547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475731#discussion_r2656382572
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
> @@ -56,6 +56,10 @@ buildPythonPackage rec {
>      urllib3
>    ];
>  
> +  pythonRelaxDeps = [
> +    "cryptoparser"

Exactly.  There certainly are valid use cases and I'm not against using it.  However, for our case here, since `cryptolyzer` and its dependencies seem to be tightly coupled (where each package requires its dependencies to be on the same version as itself), it's a good idea to bump them together.  Plus it's also not hard at all so I'd really suggest try bumping before attempting `pythonRelaxDepsHook`.
