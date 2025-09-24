From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: winboat
Date: Wed, 24 Sep 2025 17:31:26 +0000
Message-ID: <440321.c3329974259@nixpkgs.nixlore.dev>
In-Reply-To: <440321@nixpkgs.nixlore.dev>
References: <440321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440321#issuecomment-3329974259
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build the webapp as well, but the electron build is failing.
I'll maybe take time to work on this the following days.
The windows go server should then be included somewhere in the build, I didn't check where yet.
Then the freerdp runtime dependency and a NixOS module `programs.winboat.enable` to enable docker as well, and I believe we're good.

If you finish the work before I do, don't hesitate to ping me in the PR and add me as a maintainer too!
```nix
{
  stdenv,
  lib,
  buildGoModule,
  buildNpmPackage,
  electron_35,
  fetchFromGitHub,
  go,
  jq,
  libusb1
}:
let
  version = "0.8.3";

  src = fetchFromGitHub {
    owner = "TibixDev";
    repo = "winboat";
    tag = "v${version}";
    hash = "sha256-WXANI51MLK66zxmcBUuwbN87EBhGJreJpxk3+UeITvY=";
  };

  goModules = (buildGoModule {
    inherit version;
    pname = "winboat-server";
    src = "${src}/guest_server";
    vendorHash = "sha256-JglpTv1hkqxmcbD8xmG80Sukul5hzGyyANfe+GeKzQ4=";
  }).goModules;

  server = stdenv.mkDerivation {
    inherit src version goModules;
    pname = "winboat-server";

    postUnpackPhase = ''
      # Mimicking test in https://github.com/TibixDev/winboat/blob/219f4e6ee443b357fcc37d2a80c2291855eda9c0/build-guest-server.sh
      if test "$(cat nssm.exe)" != "$(cat nssm.sha1.txt)"
      then
      echo nssm.exe integrity check failed
      exit 1
      fi
    '';

    nativeBuildInputs = [ go ];

    buildPhase = ''
      cd guest_server

      export GOOS=windows
      export GOSUMDB=off
      export GOCACHE=$TMPDIR/go-cache
      export GOPATH="$TMPDIR/go"
      export GOPROXY=off
      export PACKAGE=winboat-server
      export LDFLAGS="-buildid="

      cp -r --reflink=auto "$goModules" vendor

      mkdir -p $out
      go build -o $out/winboat_guest_server.exe *.go
    '';
  };

  electron = electron_35;

  webapp = buildNpmPackage (finalAttrs: {
    inherit version src;
    pname = "winboat-webapp";

    npmDepsHash = "sha256-9Y6ENB/vPOvdDS1Bnu/8qi0lzhTZ+eaRAp/Cu2MSqys=";
    makeCacheWritable = true;

    buildInputs = [ libusb1 ];
    nativeBuildInputs = [ libusb1 electron jq ];

    dontNpmBuild = true;

    # Test electron version match
    preBuild = ''
      if [[ $(jq --raw-output '.devDependencies.electron' < package.json | sed 's/^\^\?\([0-9]\+\).*/\1/') != ${lib.escapeShellArg (lib.versions.major electron.version)} ]]; then
        echo 'ERROR: electron version mismatch'
        exit 1
      fi
    '';

    postBuild = ''
      node scripts/build.js
      # This fails
      npm exec electron-builder -- \
        --dir \
        --c.electronDist=${electron.dist} \
        --c.electronVersion=${electron.version}
    '';

    env = {
      ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
    };

    postInstall = ''
      makeWrapper ${electron}/bin/electron $out/bin/winboat \
        --add-flags $out/lib/node_modules/winboat/main.js
    '';

  });

in
  webapp
```
