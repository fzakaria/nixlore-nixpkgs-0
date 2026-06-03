From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.qhs: fix dependency bounds and tests
Date: Wed, 03 Jun 2026 18:32:09 +0000
Message-ID: <517630.rc3350958951@nixpkgs.nixlore.dev>
In-Reply-To: <517630.patch.6790716eaaff@nixpkgs.nixlore.dev>
References: <517630@nixpkgs.nixlore.dev> <517630.patch.6790716eaaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517630#discussion_r3350958951
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -832,6 +832,24 @@ with haskellLib;
> [...]
> +        '';
> +      })
> +      (
> +        self.callHackageDirect {
> +          pkg = "qhs";
> +          ver = "0.4.3";
> +          sha256 = "191015m47qdxzi8w5pvadgv95g8vk7v2gr76jzfgglyjy6zhb5wb";
> +        } { }

callHackageDirect uses IFD which is disallowed in Nixpkgs - that's why CI is failing loudly.
