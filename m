From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpod-desktop: fix build
Date: Thu, 20 Nov 2025 00:30:02 +0000
Message-ID: <463263.rc2543957722@nixpkgs.nixlore.dev>
In-Reply-To: <463263.patch.36e56e018b3d@nixpkgs.nixlore.dev>
References: <463263@nixpkgs.nixlore.dev> <463263.patch.36e56e018b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463263#discussion_r2543957722
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpod/default.nix b/pkgs/development/tools/devpod/default.nix
> @@ -87,7 +87,13 @@ let
> [...]
> -    cargoHash = "sha256-BwuV5nAQcTAtdfK4+NKEt8Cj7gqnatRwHh/BYJJrIPo=";
> +    cargoHash = "sha256-PSgBwa8sZ85W2kBrXkFVvnoYn5l1r3Jvn/LG8tITjbU=";
> +
> +    postUnpack = ''
> +      pushd source/desktop
> +      patch -p1 < ${./cargo-lock.patch}
> +      popd
> +    '';

```suggestion
    cargoPatches = [ ./cargo-lock.patch ];
```
