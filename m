From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grist-core: init at 1.7.19
Date: Fri, 25 Sep 2026 08:36:11 +0000
Message-ID: <566754.rc4102736772@nixpkgs.nixlore.dev>
In-Reply-To: <566754.patch.8f6784c045a8@nixpkgs.nixlore.dev>
References: <566754@nixpkgs.nixlore.dev> <566754.patch.8f6784c045a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754#discussion_r4102736772
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +  prefetch-yarn-deps,
> +  node-gyp-build,
> +  node-gyp,
> +  node-pre-gyp,
> +  fixup-yarn-lock,
> +
> +  sandboxEnv ? [ ],
> +  pythonFun ?

I would have put an `pythonExtraPackages` argument instead and putting `pythonEnv` in a let in. It avoids to be required to provide the default package list again if we want to add a new package.
