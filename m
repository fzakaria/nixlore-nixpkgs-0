From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python-aliases: cleanup and keep sorted
Date: Tue, 28 Oct 2025 20:37:38 +0000
Message-ID: <456439.rc2470972592@nixpkgs.nixlore.dev>
In-Reply-To: <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
References: <456439@nixpkgs.nixlore.dev> <456439.patch.76a7fa035199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456439#discussion_r2470972592
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -177,7 +178,7 @@ mapAliases {
>    cozy = throw "cozy was removed because it was not actually https://pypi.org/project/Cozy/."; # added 2022-01-14
>    criticality-score = throw "use pkgs.criticality-score instead"; # added 2024-12-31
>    cryptacular = throw "cryptacular was removed, because it was disabled on all python version since 3.6 and last updated in 2021"; # Added 2024-05-13
> -  cryptography_vectors = "cryptography_vectors is no longer exposed in python*Packages because it is used for testing cryptography only."; # Added 2022-03-23
> +  cryptography_vectors = throw "'cryptography_vectors' has been renamed to/replaced by 'cryptography-vectors'" cryptography-vectors; # Converted to throw 2025-10-28

This is wrong. Ths adds a second argument to `throw`, which is `cryptography-vectors`. We don't need that, only need the original string.
