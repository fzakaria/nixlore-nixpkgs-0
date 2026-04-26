From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: small performance wins
Date: Sun, 26 Apr 2026 19:57:16 +0000
Message-ID: <513729.rc3144073942@nixpkgs.nixlore.dev>
In-Reply-To: <513729.patch.9c56dc667093@nixpkgs.nixlore.dev>
References: <513729@nixpkgs.nixlore.dev> <513729.patch.9c56dc667093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513729#discussion_r3144073942
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -813,16 +813,6 @@ let
> [...]
> -      attrs ? outputHash
> -      -> (
> -        let
> -          algo = attrs.outputHashAlgo or (head (splitString "-" attrs.outputHash));
> -        in
> -        if algo == "md5" then throw "Rejected insecure ${algo} hash '${attrs.outputHash}'" else true
> -      );
> -

Are you sure this is always redundant? e.g. when using `inputDerivation` or something? I feel like there might be something arcane going on here, but I’m not certain. I guess it was duplicated in 8dad51a2e27d49db65d51277e57af595792e6613.
