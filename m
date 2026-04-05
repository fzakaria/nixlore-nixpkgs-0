From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound-ce: 8.3.1 -> 8.4.1
Date: Sun, 05 Apr 2026 04:21:36 +0000
Message-ID: <468937.rc3036384871@nixpkgs.nixlore.dev>
In-Reply-To: <468937.patch.667c210b4b2c@nixpkgs.nixlore.dev>
References: <468937@nixpkgs.nixlore.dev> <468937.patch.667c210b4b2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468937#discussion_r3036384871
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloodhound-ce/package.nix b/pkgs/by-name/bl/bloodhound-ce/package.nix

replace collectors section with 
```suggestion
azurehoundArtifacts = {
    darwin.amd64 = "sha256-2ljumDS91O55Wss/NFEv6FUO8+2YUg7ZIVPfy1E1eUc=";
    darwin.arm64 = "sha256-L68NQvB8wBjMRBoK0WDQiJy379VeGBd4cENB1UW+ndU=";
    linux.amd64 = "sha256-zi4K4SYRioibFmPavJiwNoelANuxdE+60L0P5G7SBd0=";
    linux.arm64 = "sha256-6OVrzHmJao4KDUlzcCml801L5qBmk7ETQCSS+UVnj4I=";
    windows.amd64 = "sha256-NwZtM9MPZNJAn4/sElgT2QnbNVe+pFFiU3xWaTeU2uI=";
    windows.arm64 = "sha256-zCZ/8e/0SYSkT+8xLoUOoQkP9lDkbO2RYdTxoVWcwbA=";
  };

  azurehoundSources = builtins.mapAttrs (
    os: arches:
    builtins.mapAttrs (
      arch: hash:
      fetchurl {
        url = "https://github.com/SpecterOps/AzureHound/releases/download/${azurehoundVersion}/azurehound_${azurehoundVersion}_${os}_${arch}.zip";
        inherit hash;
      }
    ) arches
  ) azurehoundArtifacts;

  sharphoundSrc = fetchurl {
    url = "https://github.com/SpecterOps/SharpHound/releases/download/${sharphoundVersion}/sharphound_${sharphoundVersion}_windows_x86.zip";
    hash = "sha256-/GP1LeEPXt6EvzhaOek7//39iu6i3ieGwUr/NtWyq10=";
  };

  collectors =
    let
      copyAzurehoundZips = concatLines (
        flatten (
          mapAttrsToList (
            os: arches:
            mapAttrsToList (
              arch: _: "cp ${azurehoundSources.${os}.${arch}} azurehound_${azurehoundVersion}_${os}_${arch}.zip"
            ) arches
          ) azurehoundArtifacts
        )
      );
    in
    stdenv.mkDerivation {
      pname = "bloodhound-ce-collectors";
      inherit version src;

      nativeBuildInputs = [ p7zip ];

      installPhase = ''
        mkdir -p $out/{azurehound,sharphound}

        ${copyAzurehoundZips}
        7z x 'azurehound_*.zip' '-oartifacts/*'
        (cd artifacts; 7z a -tzip -mx9 $out/azurehound/azurehound-${azurehoundVersion}.zip *)

        cp ${sharphoundSrc} $out/sharphound/sharphound-${sharphoundVersion}.zip
        for i in $out/*/*.zip; do sha256sum "$i" > "$i.sha256"; done
      '';
    };
```
