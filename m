From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule.goModules: enable strictDeps, __structuredAttrs
Date: Wed, 09 Sep 2026 10:28:21 +0000
Message-ID: <555294.rc3967325910@nixpkgs.nixlore.dev>
In-Reply-To: <555294@nixpkgs.nixlore.dev>
References: <555294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555294#discussion_r3967325910
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/tests/goModules/package.nix b/pkgs/build-support/go/tests/goModules/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  talosctl,
> +  cloudquery,
> +  rdpgw,
> +  ...
> +}:
> +
> +lib.recurseIntoAttrs {
> +  # for proxyVendor = true;

Should these tests assert that the thing that we're testing for is still set / still has the same value?
We could quietly lose test coverage if a package implementation changes: since there is nothing pointing from the packages to these tests it would be easy to miss that they are used here for a specific purpose.
