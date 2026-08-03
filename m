From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 26.7.0 -> 26.8.0
Date: Mon, 03 Aug 2026 18:52:13 +0000
Message-ID: <548881.rc3706863054@nixpkgs.nixlore.dev>
In-Reply-To: <548881.patch.911076f1b11b@nixpkgs.nixlore.dev>
References: <548881@nixpkgs.nixlore.dev> <548881.patch.911076f1b11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548881#discussion_r3706863054
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -71,6 +65,11 @@ stdenv.mkDerivation (finalAttrs: {
>    __darwinAllowLocalNetworking = true;
>  
>    postPatch = ''
> +    # The bundled Yarn release is newer than yarn-berry_4, and the two disagree
> +    # on builtin patch hashes. Letting it run would re-resolve the lockfile.
> +    substituteInPlace .yarnrc.yml \
> +      --replace-fail "yarnPath: .yarn/releases/yarn-4.17.1.cjs" ""

How about using `sed -i /yarnPath/d` so the line doesn't have to be updated?
