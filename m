From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cogfly: init at 1.2.5
Date: Thu, 01 Oct 2026 20:32:48 +0000
Message-ID: <560694.rc4160180918@nixpkgs.nixlore.dev>
In-Reply-To: <560694.patch.e31a2340212e@nixpkgs.nixlore.dev>
References: <560694@nixpkgs.nixlore.dev> <560694.patch.e31a2340212e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560694#discussion_r4160180918
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cogfly/package.nix b/pkgs/by-name/co/cogfly/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  mitmCache = pkgs.gradle.fetchDeps {
> +    pkg = finalAttrs.finalPackage;
> +    data = ./deps.json;
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +  __darwinAllowLocalNetworking = true;

you specified this darwin specific attribute here, but `meta.platforms` indicates it only builds on `x86_64-linux`. 

Can remove this if you are only building for `*-linux` platforms.
