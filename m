From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cassandra-driver: unbreak for Python >= 3.13
Date: Sun, 12 Oct 2025 19:12:04 +0000
Message-ID: <451416.rc2424780459@nixpkgs.nixlore.dev>
In-Reply-To: <451416.patch.3dafbf5b08ec@nixpkgs.nixlore.dev>
References: <451416@nixpkgs.nixlore.dev> <451416.patch.3dafbf5b08ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451416#discussion_r2424780459
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
> @@ -36,6 +36,14 @@ buildPythonPackage rec {
>      hash = "sha256-RX9GLk2admzRasmP7LCwIfsJIt8TC/9rWhIcoTqS0qc=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "Maintain-compatibility-with-CPython-3.13.patch";
> +      url = "https://github.com/datastax/python-driver/pull/1242.patch";

Suggest referencing `https://github.com/datastax/python-driver/commit/b144a84a1f97002c4545b335efaac719519cd9fa.patch` instead, which is the commit that actually made it into upstream's `master` branch.
