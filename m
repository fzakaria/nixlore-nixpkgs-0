From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.acme: init at 0.4.1
Date: Mon, 10 Nov 2025 18:25:27 +0000
Message-ID: <433676.rc2511549199@nixpkgs.nixlore.dev>
In-Reply-To: <433676@nixpkgs.nixlore.dev>
References: <433676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433676#discussion_r2511549199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -66,6 +70,61 @@ in
> [...]
> +          };
> +          combined =
> +            runCommand "vendored-repo"
> +              {
> +                nativeBuildInputs = [
> +                  rustPlatform.cargoSetupHook
> +                ];
> +                cargoDeps = rustPlatform.importCargoLock {

We cannot just use cargoDeps and avoid the extra derivation?
