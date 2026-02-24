From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvibrant: init at 1.1.0
Date: Tue, 24 Feb 2026 02:41:04 +0000
Message-ID: <492430.rc2844173972@nixpkgs.nixlore.dev>
In-Reply-To: <492430.patch.05fda05ad3a5@nixpkgs.nixlore.dev>
References: <492430@nixpkgs.nixlore.dev> <492430.patch.05fda05ad3a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492430#discussion_r2844173972
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvibrant/package.nix b/pkgs/by-name/nv/nvibrant/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    meson setup --buildtype release ./build
> +    ninja -C ./build
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ./build/${pname} $out/bin
> +  '';

```suggestion
  src = fetchFromGitHub {
    owner = "Tremeschin";
    repo = "nvibrant";
    rev = "ba3f723a6cb5930db38186f9fbb9d71e9047eb13";
    hash = "sha256-Ws8Pxwtg5KaG5kktvoTM9VgQnTG5MGbFNgB3d10R7EM=";
    fetchSubmodules = true;
  };

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
  ];

  mesonBuildType = "release";
```
