From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dataset: modernize
Date: Thu, 14 Aug 2025 14:56:52 +0000
Message-ID: <433476.rc2276880520@nixpkgs.nixlore.dev>
In-Reply-To: <433476.rc2276705025@nixpkgs.nixlore.dev>
References: <433476@nixpkgs.nixlore.dev> <433476.rc2276705025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433476#discussion_r2276880520
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataset/default.nix b/pkgs/development/python-modules/dataset/default.nix
> @@ -1,26 +1,33 @@
> [...]
>    disabled = pythonOlder "3.7";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-d9NiEY9nqMu0hI29MKs2K5+nz+vb+vQmycUAyziWmpk=";
> +  src = fetchFromGitHub {
> +    owner = "pudo";
> +    repo = "dataset";

The `repo` argument shouldn't change when `pname` changes. It's not uncommon that we change `pname` for different variants of a package, and I don't want such change to affect `repo`.
