From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 00:36:33 +0000
Message-ID: <547493.rc3687210986@nixpkgs.nixlore.dev>
In-Reply-To: <547493.r4824360554@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.r4824360554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3687210986
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kenjutu-kjn/package.nix b/pkgs/by-name/ke/kenjutu-kjn/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "kenjutu-bin";
> +  version = cargoToml.workspace.package.version;
> +  inherit src;
> +  cargoHash = "sha256-EQw7yRlz6lxwB4f1d0bNdHga1lmOJponfkK+2oqr1SA=";
> +
> +  # A requirement to execute the tests, as this tool uses  as a dependency by default

If it's needed for tests, I think `nativeCheckInputs` should be used instead
