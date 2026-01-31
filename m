From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttypr: init at 0.3.6
Date: Sat, 31 Jan 2026 22:46:46 +0000
Message-ID: <429490.rc2750137550@nixpkgs.nixlore.dev>
In-Reply-To: <429490.patch.b82c71232702@nixpkgs.nixlore.dev>
References: <429490@nixpkgs.nixlore.dev> <429490.patch.b82c71232702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429490#discussion_r2750137550
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttypr/package.nix b/pkgs/by-name/tt/ttypr/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "hotellogical05";
> +    repo = "ttypr";
> +    rev = "9b9c7640c6e7378699e9fccc0a13d9047d4f45a5";
> +    hash = "sha256-M74COe/+0+VSpL8dA+Gj/HxQoP8WW8SZ9rdKneK5BWE=";
> +  };
> +
> +  cargoHash = "sha256-p36QPk8x1m5iUCa2PxPH5Fk+fwTFxaCJvHnKJadTw9U=";

You might consider adding an update script since the default one does not support `cargoHash`.
```suggestion
  cargoHash = "sha256-p36QPk8x1m5iUCa2PxPH5Fk+fwTFxaCJvHnKJadTw9U=";
  
  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };
```
