From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gensim: fix build with python 3.14
Date: Tue, 14 Jul 2026 15:53:35 +0000
Message-ID: <541782.rc3580551110@nixpkgs.nixlore.dev>
In-Reply-To: <541782.patch.fcbfba63a629@nixpkgs.nixlore.dev>
References: <541782@nixpkgs.nixlore.dev> <541782.patch.fcbfba63a629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541782#discussion_r3580551110
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gensim/default.nix b/pkgs/development/python-modules/gensim/default.nix
> @@ -31,6 +32,17 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    # Fall back to serial chunkize when the multiprocessing start method is not
> +    # "fork" (the default changed to "forkserver" on Linux with Python 3.14).
> +    # https://github.com/piskvorky/gensim/pull/3649
> +    (fetchpatch2 {
> +      url = "https://github.com/piskvorky/gensim/commit/8590d940320d73f4be7d67b88a45608c37944e84.patch?full_index=1";
> +      includes = [ "gensim/utils.py" ];
> +      hash = "sha256-KyvkpXJ0V/F2cP9ysmqXjqNw78VsTQfDJ+J58KT1Rsw=";

Link to not yet merged commits is not stable (may change due to rebase for example). We should vendor it in this case.
