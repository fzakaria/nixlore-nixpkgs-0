From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: 2024-09-23 -> 2024-09-23-unstable-2026-03-20
Date: Tue, 07 Apr 2026 09:57:17 +0000
Message-ID: <507234.rc3044234062@nixpkgs.nixlore.dev>
In-Reply-To: <507234.rc3039960532@nixpkgs.nixlore.dev>
References: <507234@nixpkgs.nixlore.dev> <507234.rc3039960532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507234#discussion_r3044234062
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxotron/package.nix b/pkgs/by-name/fo/foxotron/package.nix
> @@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
>        extraPrefix = "externals/assimp/";
>        hash = "sha256-rk0EFmgeZVwvx3NJOOob5Jwj9/J+eOtuAzfwp88o+J4=";
>      })
> +    ./fix-mmd-cstdint.patch

I just checked again that while the assimp upstream does not have this include, it still do compile for some reason. So it is unnecessary to create a PR for this.
The foxotron upstream also has some recent commits that bumps its dependencies. I did some quick test that most of the patching in this derivation could be get rid of.
So I think the proper solution is to either keep this small patch as is until next version or bump to unstable.
What do you think?
