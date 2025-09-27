From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librevna: init at 1.6.5
Date: Sat, 27 Sep 2025 17:10:50 +0000
Message-ID: <446590.rc2384250059@nixpkgs.nixlore.dev>
In-Reply-To: <446590.patch.fae658c82c74@nixpkgs.nixlore.dev>
References: <446590@nixpkgs.nixlore.dev> <446590.patch.fae658c82c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446590#discussion_r2384250059
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librevna/package.nix b/pkgs/by-name/li/librevna/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    owner = "jankae";
> +    repo = "LibreVNA";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-3iQO4iUhRJWFqqrMMKXslPm8wtl+WaEa9HTrv5bKHJ4=";
> +  };
> +
> +  sourceRoot = "${finalAttrs.src.name}/Software/PC_Application/LibreVNA-GUI";
> +

```suggestion

  postPatch = ''
    substituteInPlace resources/librevna.desktop \
      --replace-warn Exec=/opt/LibreVNA-GUI Exec=$out/bin/LibreVNA-GUI
  '';

```
