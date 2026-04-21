From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.acme: init at 0.4.1
Date: Tue, 21 Apr 2026 08:44:37 +0000
Message-ID: <433676.rc3116165133@nixpkgs.nixlore.dev>
In-Reply-To: <433676.rc2511549199@nixpkgs.nixlore.dev>
References: <433676@nixpkgs.nixlore.dev> <433676.rc2511549199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433676#discussion_r3116165133
X-GitHub-Login: nyanloutre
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

I used this documentation:
https://nixos.org/manual/nixpkgs/stable/#compiling-non-rust-packages-that-include-rust-code
Was this wrong ?
