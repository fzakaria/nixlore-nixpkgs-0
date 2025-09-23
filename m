From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: winboat
Date: Tue, 23 Sep 2025 19:34:35 +0000
Message-ID: <440321.c3325292475@nixpkgs.nixlore.dev>
In-Reply-To: <440321@nixpkgs.nixlore.dev>
References: <440321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440321#issuecomment-3325292475
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build the windows go server, here's the code.
The electron app still needs to be built.

```nix
{
  stdenv,
  buildGoModule,
  fetchFromGitHub,
  go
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

in stdenv.mkDerivation {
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
}
```

I had to use buildGoModule only for dependencies fetching, and build the final Go package myself, as it's not made to build Windows executables, and don't want a `*.go` file list on the command line.
If someone manage to circumvent this limitation of `buildGoModule`, I'll be happy to see this ^^
