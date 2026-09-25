From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-plugins: Use `finalAttrs` pattern, fix `meta.changelog`
Date: Fri, 25 Sep 2026 14:34:19 +0000
Message-ID: <510073.rc4105561338@nixpkgs.nixlore.dev>
In-Reply-To: <510073.rc4105499858@nixpkgs.nixlore.dev>
References: <510073@nixpkgs.nixlore.dev> <510073.rc4105499858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510073#discussion_r4105561338
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildstream-plugins/default.nix b/pkgs/development/python-modules/buildstream-plugins/default.nix
> @@ -24,9 +29,27 @@ buildPythonPackage rec {
> [...]
>  
> -  # Do not run pyTest, causes infinite recursion as `buildstream-plugins`
> -  # depends on `Buildstream`, and vice-versa for tests.
> -  # May be fixable by skipping certain tests? TODO.
> +  dependencies = [
> +    # `buildstream` bundles `buildstream-plugins` by default, which would
> +    # otherwise cause infinite recursion between the two packages.
> +    (buildstream.override { enableBuildstreamPlugins = false; })

Hm. How would you approach it? We need `buildstream` made available, so I need to work around this.
