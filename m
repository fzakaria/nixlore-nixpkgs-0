From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] top-level/all-packages: remove overwriting by-name callPackage
Date: Mon, 20 Oct 2025 19:06:25 +0000
Message-ID: <453948.rc2445866825@nixpkgs.nixlore.dev>
In-Reply-To: <453948.patch.c26212f0aeb0@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev> <453948.patch.c26212f0aeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948#discussion_r2445866825
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_7/package.nix b/pkgs/by-name/ba/bazel_7/package.nix
> @@ -34,8 +34,9 @@
>    libtool,
>    darwin,
>    # Allow to independently override the jdks used to build and run respectively
> -  buildJdk,
> -  runJdk,
> +  jdk21_headless,
> +  withBuildJdk ? jdk21_headless,
> +  withRunJdk ? jdk21_headless,

These are in a commit titled “plfit: improve override interface”.

Same comment about appending `Package` to these names applies – although in this case, there is no conflict anyway, so I think we could skip the rename here as surplus to requirements for now. If we don’t, I would prefer to see a `let buildJdk = withBuildJdkPackage; runJdk = withRunJdkPackage; in …`, otherwise the code reads weirdly.
