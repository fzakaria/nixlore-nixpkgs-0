From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: support dynamic modules
Date: Wed, 02 Sep 2026 17:27:39 +0000
Message-ID: <537190.rc3916837870@nixpkgs.nixlore.dev>
In-Reply-To: <537190.patch.27719f242554@nixpkgs.nixlore.dev>
References: <537190@nixpkgs.nixlore.dev> <537190.patch.27719f242554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537190#discussion_r3916837870
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -167,6 +172,13 @@ stdenv.mkDerivation {
>    ++ lib.optional (
>      stdenv.buildPlatform != stdenv.hostPlatform
>    ) "--crossbuild=${stdenv.hostPlatform.uname.system}::${stdenv.hostPlatform.uname.processor}"
> +  ++ lib.optionals (dynamicModules != [ ]) [
> +    # Dynamic modules need the stable ABI that --with-compat provides.
> +    "--with-compat"
> +    # Pin the modules dir to an absolute path so the built .so lands in
> +    # $out/modules on every nginx variant. openresty's prefix is $out/nginx.

Why do we care about what openresty's prefix is?

And honestly, having absolute paths for plugins and whatnot is standard practice in nixpkgs, so I don't think it makes sense to write a comment for that.
