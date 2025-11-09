From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt720dw: init at 3.5.0-1
Date: Sun, 09 Nov 2025 20:35:53 +0000
Message-ID: <460141.rc2508311012@nixpkgs.nixlore.dev>
In-Reply-To: <460141.patch.96524407a4a1@nixpkgs.nixlore.dev>
References: <460141@nixpkgs.nixlore.dev> <460141.patch.96524407a4a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460141#discussion_r2508311012
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt720dw/package.nix b/pkgs/by-name/cu/cups-brother-dcpt720dw/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    hash = "sha256-ToUFGnHxd6rnLdfhdDGzhvsgFJukEAVzlm79hmkSV3E=";
> +  };
> +
> +  nativeBuildInputs = [
> +    dpkg
> +    makeWrapper
> +  ];
> +  buildInputs = [ perl ];

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "cups-brother-dcpt720dw";
  version = "3.5.0-1";

  src = fetchurl {
    url = "https://download.brother.com/welcome/dlf105179/dcpt720dwpdrv-${finalAttrs.version}.i386.deb";
    hash = "sha256-ToUFGnHxd6rnLdfhdDGzhvsgFJukEAVzlm79hmkSV3E=";
  };

  strictDeps = true;
  buildInputs = [ perl ];
  nativeBuildInputs = [
    dpkg
    makeWrapper
  ];
```
