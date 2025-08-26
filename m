From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel: bazel_6 -> bazel_7; bazel_6: drop
Date: Tue, 26 Aug 2025 07:39:27 +0000
Message-ID: <435096.rc2300091544@nixpkgs.nixlore.dev>
In-Reply-To: <435096.patch.95cfbc3383cc@nixpkgs.nixlore.dev>
References: <435096@nixpkgs.nixlore.dev> <435096.patch.95cfbc3383cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435096#discussion_r2300091544
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -221,7 +225,8 @@ let
>      name = "bazel-build-${pname}-${version}";
>  
>      # See https://github.com/google/jax/blob/main/.bazelversion for the latest.
> -    bazel = bazel_6;
> +    #bazel = bazel_6;
> +    bazel = bazel;

This causes infinite recursion (and breaks nixpkgs evaluation), right?
