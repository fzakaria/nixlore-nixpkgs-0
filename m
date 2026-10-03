From: "AlexAntonik" <AlexAntonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-ori: init at 0.1
Date: Sat, 03 Oct 2026 17:07:45 +0000
Message-ID: <569644.rc4174062620@nixpkgs.nixlore.dev>
In-Reply-To: <569644.patch.3018633ed665@nixpkgs.nixlore.dev>
References: <569644@nixpkgs.nixlore.dev> <569644.patch.3018633ed665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569644#discussion_r4174062620
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-ori/package.nix b/pkgs/by-name/fc/fcitx5-ori/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  meta = {
> +    description = "A simple theme with round corners for fcitx5.";
> +    homepage = "https://github.com/Reverier-Xu/Fluent-fcitx5";
> +    license = lib.licenses.mpl20;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ cubewhy ];
> +  };
> +}

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "fcitx5-ori";
  version = "0.1";

  src = fetchFromGitHub {
    owner = "Reverier-Xu";
    repo = "Ori-fcitx5";
    rev = "v${finalAttrs.version}";
    hash = "sha256-wspAM/LM7v4VWWhD+Jf+IyAziUoPEXk84X2ZqxGiSoI=";
  };

  __structuredAttrs = true;
  strictDeps = true;

  nativeBuildInputs = [ jdupes ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/fcitx5/themes
    cp -r OriDark OriLight $out/share/fcitx5/themes
    jdupes --quiet --link-soft --recurse $out/share

    runHook postInstall
  '';

  meta = {
    description = "A simple theme with round corners for fcitx5.";
    homepage = "https://github.com/Reverier-Xu/Fluent-fcitx5";
    license = lib.licenses.mpl20;
    platforms = lib.platforms.all;
    maintainers = with lib.maintainers; [ cubewhy ];
  };
})
```
