From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Thu, 26 Mar 2026 18:56:51 +0000
Message-ID: <498942.rc2997048074@nixpkgs.nixlore.dev>
In-Reply-To: <498942@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#discussion_r2997048074
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shelfmark/frontend.nix b/pkgs/by-name/sh/shelfmark/frontend.nix
> @@ -0,0 +1,25 @@
> [...]
> +  callPackage,
> +}:
> +let
> +  common = callPackage ./common.nix { };
> +in
> +buildNpmPackage {
> +  pname = "shelfmark-frontend";
> +  inherit (common) version;

... and use

```suggestion
  inherit (shelfmark) version;
```
here.
