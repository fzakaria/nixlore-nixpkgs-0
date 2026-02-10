From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freenet-core: init at 0.1.118
Date: Tue, 10 Feb 2026 11:42:42 +0000
Message-ID: <489041.rc2787471582@nixpkgs.nixlore.dev>
In-Reply-To: <489041.patch.90b7a4915c2b@nixpkgs.nixlore.dev>
References: <489041@nixpkgs.nixlore.dev> <489041.patch.90b7a4915c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489041#discussion_r2787471582
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freenet-core/package.nix b/pkgs/by-name/fr/freenet-core/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +in
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "freenet-core";
> +  inherit version;
> +
> +  src = fetchCrate {
> +    pname = "freenet";
> +    inherit version;

Please use finalAttrs.version, it allows you to remove version from let in
