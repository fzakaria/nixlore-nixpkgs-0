From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: small performance wins
Date: Sun, 26 Apr 2026 19:52:41 +0000
Message-ID: <513729.rc3144067737@nixpkgs.nixlore.dev>
In-Reply-To: <513729.patch.9c56dc667093@nixpkgs.nixlore.dev>
References: <513729@nixpkgs.nixlore.dev> <513729.patch.9c56dc667093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513729#discussion_r3144067737
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -589,19 +596,19 @@ let
> [...]
> -          buildInputs = elemAt (elemAt dependencies 1) 1;
> -          depsTargetTarget = head (elemAt dependencies 2);
> +          depsBuildBuild = head buildDependencies;
> +          nativeBuildInputs = elemAt buildDependencies 1;
> +          depsBuildTarget = elemAt buildDependencies 2;
> +          depsHostHost = head hostDependencies;
> +          buildInputs = elemAt hostDependencies 1;
> +          depsTargetTarget = head targetDependencies;

Wouldn’t it be better to just make all of these separate variables, too, and skip the list indexing entirely?

(I admit that part of my motivation here is that i really quite dislike the inconsistency of using `head` for index 0.)
