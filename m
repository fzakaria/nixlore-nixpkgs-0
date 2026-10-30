From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkProtonBinDerivation: init
Date: Fri, 30 Oct 2026 05:25:36 +0000
Message-ID: <580401.c6515692886@nixpkgs.nixlore.dev>
In-Reply-To: <580401@nixpkgs.nixlore.dev>
References: <580401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580401#issuecomment-6515692886
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have proton-cachyos ready tp go but I figured it needed its own PR given its initing a whole package

cachyos has an x86_64_v3 version but I have no idea to go about adding that
```nix
{
  lib,
  mkProtonBinDerivation,
  fetchzip,
}:
mkProtonBinDerivation (finalAttrs: {
  steamDisplayName = "CachyOS-Proton";

  pname = "proton-cachyos-bin";
  version = "11.0-20261015";

  passthru = {
    variants = {
      "x86_64-linux" = {
        toolName = "proton-cachyos-${finalAttrs.version}-slr-x86_64";
        src = fetchzip {
          url = "https://github.com/CachyOS/proton-cachyos/releases/download/cachyos-${finalAttrs.version}-slr/proton-cachyos-${finalAttrs.version}-slr-x86_64.tar.xz";
          hash = "sha256-Vb1AvDQLIpgxr3ABPMstM3DFRN1tfUD+6OnhQirMnAQ=";
        };
      };
      "aarch64-linux" = {
        toolName = "proton-cachyos-${finalAttrs.version}-slr-arm64";
        src = fetchzip {
          url = "https://github.com/CachyOS/proton-cachyos/releases/download/cachyos-${finalAttrs.version}-slr/proton-cachyos-${finalAttrs.version}-slr-arm64.tar.xz";
          hash = "sha256-xV683d43wjkDyERXknf4yDzQbWVlD3w+Wo4H6AxeIis=";
        };
      };
    };

    # Upstream tags releases as `cachyos-<version>-slr`
    latestVersionCommand = ''
      curl -fsSL "https://api.github.com/repos/CachyOS/proton-cachyos/releases" \
        | jq -er 'map(select(.prerelease == false and (.tag_name | startswith("cachyos-") and endswith("-slr"))))
          | .[0].tag_name | ltrimstr("cachyos-") | rtrimstr("-slr")'
    '';
  };

  meta = {
    description = ''
      Compatibility tool for Steam Play based on Wine and additional components.

      (This is intended for use in the `programs.steam.extraCompatPackages` option only.)
    '';
    homepage = "https://github.com/CachyOS/proton-cachyos";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [
      mistyttm
    ];
  };
})
```
