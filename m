From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.12.3 -> 0.12.9
Date: Tue, 23 Sep 2025 11:30:30 +0000
Message-ID: <445185.rc2371991769@nixpkgs.nixlore.dev>
In-Reply-To: <445185.patch.17bc493e8889@nixpkgs.nixlore.dev>
References: <445185@nixpkgs.nixlore.dev> <445185.patch.17bc493e8889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445185#discussion_r2371991769
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
> @@ -5,15 +5,21 @@
> [...]
>  }:
> +let
> +  githubTag = "0.12.9";
> +  sourceHash = "sha256-uyNY8vvagIINEVFKzoGB4oxvOIYwIg80yso8UDc1e/w=";
> +  npmHash = "sha256-2zpJgkDXZoMWI6SkcfrhzozAITUR9ZUVtMbRtYKM13w=";
> +  goHash = "sha256-8Sr7MYQnIfNx9hvfjCTYKQOUZIBxpGPbsR75jEB0mbk=";
> +in
>  buildGoModule rec {

`rec` should be slowly replaced with the `finalAttrs` syntax, which will make the `let` `in` block depricated.
I am also not sure if the update-script will work if the hashes are somewhere else in the nix file.
