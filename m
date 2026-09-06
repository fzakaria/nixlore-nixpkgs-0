From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaml-cpp: 0.8.0 -> 0.9.0
Date: Sun, 06 Sep 2026 18:31:48 +0000
Message-ID: <560590.rc3944880097@nixpkgs.nixlore.dev>
In-Reply-To: <560590.rc3944813463@nixpkgs.nixlore.dev>
References: <560590@nixpkgs.nixlore.dev> <560590.rc3944813463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560590#discussion_r3944880097
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaml-cpp/package.nix b/pkgs/by-name/ya/yaml-cpp/package.nix
> @@ -48,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
>  
> -  passthru.updateScript = gitUpdater { };
> +  passthru.updateScript = gitUpdater { rev-prefix = "yaml-cpp-"; };

there are some places where it differs afaik (e.g. if you want to update a `cargoHash` along with an update, i don't believe `gitUpdater` does that), but i think they do the same thing here so we'll defer to opna2608's preference as the maintainer.
