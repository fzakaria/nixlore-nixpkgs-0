From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semtools: init at 1.2.0
Date: Wed, 03 Sep 2025 15:37:29 +0000
Message-ID: <439804.rc2319369709@nixpkgs.nixlore.dev>
In-Reply-To: <439804.patch.fcea3563e6d7@nixpkgs.nixlore.dev>
References: <439804@nixpkgs.nixlore.dev> <439804.patch.fcea3563e6d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439804#discussion_r2319369709
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/semtools/package.nix b/pkgs/by-name/se/semtools/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-irLhwlNnB3G63WUGV2wo+LQGQgNHYzu/vb/RM/G6Fdc=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  checkFlags = lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [

```suggestion
  checkFlags = lib.optionals (stdenv.hostPlatform.system == "x86_64-darwin") [
```
