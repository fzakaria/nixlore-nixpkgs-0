From: "green-lad" <green-lad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: obs-studio-plugins.obs-shaderfilter
Date: Mon, 14 Sep 2026 16:48:14 +0000
Message-ID: <556310.c5667496600@nixpkgs.nixlore.dev>
In-Reply-To: <556310@nixpkgs.nixlore.dev>
References: <556310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556310#issuecomment-5667496600
X-GitHub-Login: green-lad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OBS seems to have deprecated ``obs_properties_add_button``.
This [commit](https://github.com/exeldro/obs-shaderfilter/commit/851c61eb4e293704360068d7bb8c93a251bb5718) from May 21 2026 has that fixed, but the latest Version, that is also used here, is 2.6.0 from Dec 27 2025.

For now I will use the above commit in a custom package. The shader-filter seems to work fine in OBS (32.2.2).
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  obs-studio,
  qt6,
}:

stdenv.mkDerivation rec {
  pname = "obs-shaderfilter";
  version = "851c61eb4e293704360068d7bb8c93a251bb5718";

  src = fetchFromGitHub {
    owner = "exeldro";
    repo = "obs-shaderfilter";
    rev = version;
    sha256 = "sha256-owQ8bQriyLrq4ekNUy7TPS3jnOzCXBNex5M5EHk2K6M=";
  };

  nativeBuildInputs = [ cmake ];
  buildInputs = [
    obs-studio
    qt6.qtbase
  ];

  cmakeFlags = [
    "-DBUILD_OUT_OF_TREE=On"
  ];

  dontWrapQtApps = true;

  postInstall = ''
    rm -rf $out/obs-plugins
    mv $out/data $out/share/obs
  '';

  meta = {
    description = "OBS Studio filter for applying an arbitrary shader to a source";
    homepage = "https://github.com/exeldro/obs-shaderfilter";
    maintainers = with lib.maintainers; [ flexiondotorg ];
    license = lib.licenses.gpl2Plus;
    inherit (obs-studio.meta) platforms;
  };
}
```
I created a [issue](https://github.com/exeldro/obs-shaderfilter/issues/107) to request a version 2.6.1 to get new build artifacts. After that, the version can be bumped here.
