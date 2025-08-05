From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl: require 'sys/ioctl.ph'; doesn't work
Date: Tue, 05 Aug 2025 08:10:53 +0000
Message-ID: <430927.c3154033914@nixpkgs.nixlore.dev>
In-Reply-To: <430927@nixpkgs.nixlore.dev>
References: <430927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430927#issuecomment-3154033914
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might make sense to just do this for all header files in glibc, and put it in `$PERL5LIB` by default.

Do any other distros do this?

Perhaps a package function like this which can be added to `$PERL5LIB` when needed:

```nix
{ stdenv
, perlPackages
, headerFiles ? [ ]  # e.g. [ "${pkgs.glibc.dev}/include/sys/syscall.h" ]
, headerDirs ? [ ]  # e.g. [ "${pkgs.glibc.dev}/include" ]
}:

perlPackages.toPerlModule (stdenv.mkDerivation {
  pname = "perl-headers";
  inherit (perlPackages.perl) version;

  nativeBuildInputs = [ perlPackages.perl ];

  inherit headerFiles headerDirs;

  dontUnpack = true;

  buildFlags = [ "-l" "-h" ];

  buildPhase = ''
    runHook preBuild

    mkdir -p build

    local flagsArray=(-d build)
    concatTo flagsArray buildFlags buildFlagsArray

    echoCmd 'build flags' "''${flagsArray[@]}"

    local -a headerFilesArray
    concatTo headerFilesArray headerFiles

    for h in "''${headerFilesArray[@]}"; do
      mkdir -p build"$(dirname "$h")"
      h2ph "''${flagsArray[@]}" "$h"
    done

    local -a headerDirsArray
    concatTo headerDirsArray headerDirs

    for d in "''${headerDirsArray[@]}"; do
      h2ph "''${flagsArray[@]}" -r "$d"
    done

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    find build'${builtins.storeDir}'/* -type f -print0 | while IFS="" read -r -d "" ph; do
      sed -i -e 's,${builtins.storeDir}/[^/]\+,'"$out"',g' "$ph"
    done

    if [ -n "$(shopt -s nullglob; echo build/*.ph)" ]; then
      mkdir -p "$out"
      mv -f build/*.ph build'${builtins.storeDir}'/*/* "$out"
    else
      echo "ERROR: no Perl headers were generated, check headerFiles and headerDirs." >&2
    fi

    runHook postInstall
  '';
})
```
