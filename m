From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ledgerblue: fix by dropping unused `future` dep
Date: Mon, 30 Nov 2026 20:20:13 +0000
Message-ID: <438702.rc4744953844@nixpkgs.nixlore.dev>
In-Reply-To: <438702.patch.dc06a0111f77@nixpkgs.nixlore.dev>
References: <438702@nixpkgs.nixlore.dev> <438702.patch.dc06a0111f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438702#discussion_r4744953844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ledgerblue/default.nix b/pkgs/development/python-modules/ledgerblue/default.nix
> @@ -33,6 +33,14 @@ buildPythonPackage rec {
>      hash = "sha256-6s2V8cXik6jEg8z3UK49qVwodPbwXMIkWk7iJ7OY0rM=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "ledgerblue-no-future.patch";
> +      url = "https://github.com/LedgerHQ/blue-loader-python/commit/40a9904933bbf9d9bb50f20b942215725e2f8e2c.patch";

That commit is not merged, but I do not think we even need a commit, pythonRemoveDeps should work here.
