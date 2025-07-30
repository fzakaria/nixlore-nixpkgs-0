From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wahay: init at 0.2
Date: Wed, 30 Jul 2025 09:36:21 +0000
Message-ID: <429517.rc2242077336@nixpkgs.nixlore.dev>
In-Reply-To: <429517.patch.f3245b67d085@nixpkgs.nixlore.dev>
References: <429517@nixpkgs.nixlore.dev> <429517.patch.f3245b67d085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429517#discussion_r2242077336
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wahay/package.nix b/pkgs/by-name/wa/wahay/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  meta = src.meta // {
> +    description = "Easy-to-use, secure and decentralized conference call application ";
> +    homepage = "https://wahay.org/";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ dvn0 ];
> +    mainProgram = "wahay";
> +  };
> +}

`buildGoModule` supports using a `finalAttrs` pattern nowadays:

```suggestion
buildGoModule (finalAttrs: {
  pname = "wahay";
  version = "0.2";

  src = fetchFromGitHub {
    owner = "digitalautonomy";
    repo = "wahay";
    tag = "v${finalAttrs.version}";
    hash = "sha256-59gVGDElIs+OQ/ELwOFjz6YqG18iHqoa2yYF2Ddi0/o=";
  };

  vendorHash = "sha256-w8lUnvy5dPMHWbzyyTq9Q/kE/4vSuOHffaY9CeasvQ0=";

  buildInputs = [
    gtk3
  ];

  nativeBuildInputs = [
    pkg-config
    gnumake
    git
    rubyPackages.sass
  ];

  #
  buildPhase = ''
    runHook preBuild

    make BUILD_DIR=$out/bin TAG_VERSION=v${finalAttrs.version} build

    runHook postBuild
  '';

  checkFlags = [
    "-skip=ConfigSuite.Test_CreateTempDir_createsTempFileInWahayDirectory"
  ];

  doCheck = false;
  doInstallCheck = true;

  meta = src.meta // {
    description = "Easy-to-use, secure and decentralized conference call application ";
    homepage = "https://wahay.org/";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ dvn0 ];
    mainProgram = "wahay";
  };
})
```
