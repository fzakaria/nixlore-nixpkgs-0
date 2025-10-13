From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speakeasy-cli: init at 1.636.3
Date: Mon, 13 Oct 2025 13:11:59 +0000
Message-ID: <451628.rc2426315199@nixpkgs.nixlore.dev>
In-Reply-To: <451628.patch.2bf04e066ffc@nixpkgs.nixlore.dev>
References: <451628@nixpkgs.nixlore.dev> <451628.patch.2bf04e066ffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451628#discussion_r2426315199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speakeasy-cli/package.nix b/pkgs/by-name/sp/speakeasy-cli/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm 755 ./speakeasy $out/bin/speakeasy
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    sources = {

This is missleading as we are not using finalAttrs and overrides here will not work correctly.
