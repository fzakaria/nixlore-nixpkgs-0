From: "hnwxp2vj" <hnwxp2vj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Havoc Framework
Date: Fri, 01 Aug 2025 15:26:16 +0000
Message-ID: <429930.c3144955700@nixpkgs.nixlore.dev>
In-Reply-To: <429930@nixpkgs.nixlore.dev>
References: <429930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429930#issuecomment-3144955700
X-GitHub-Login: hnwxp2vj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like you have opened several package requests in quick succession. Do you plan on packaging those as pull requests? Are there any blockers to you adding those in Nixpkgs? Do you need help with packaging?
> 
> We removed the package request template to discourage issues like these, as they often end up causing undue maintenance burden by having people build derivations for packages they don't care about. It would be considerably more sustainable to have you as the developer and maintainer of these packages in Nixpkgs.

Hi! I tried to implement these in an overlay, but I'm still learning. I'm excited to learn how to do it, and I'm sure it will be a lot of fun once I figure it out. In the meantime, I was hoping that someone could add it to nixpkgs.

I tried to implement havoc, but I'll get some errors. I would like to fix them, but I don't really now how. The language documentation isn't that helpful for me. I would absolutely love some help here! This is what I've got so far:
```nix
{
  lib,
  stdenv,
  buildGoModule,
  fetchFromGitHub,
  gcc,
  cmake,
  qt5,
  python3,
}:
let
  pname = "havoc-framework";
  version = "2025-07-10";

  src = fetchFromGitHub {
    owner = "HavocFramework";
    repo = "Havoc";
    rev = "92d6c9e8662efb29cc8f6e09e3d1265a3a841c8a";
    hash = "sha256-QU6frOXjNC6k/emSNVbYZwf0sg75vq40SRwkoEIlr5M=";
  };

  teamserver = buildGoModule (finalAttrs: {
    inherit pname version src;

    sourceRoot = "${finalAttrs.src.name}/teamserver";
    vendorHash = "sha256-uxlZXqucTMavrtW5nB1P69XVu6668nh6k4S0BTiwgn4=";

    ldflags = [
      "-s"
      "-w"
      "-X cmd.VersionCommit=${finalAttrs.src.rev}"
    ];

    doCheck = false;
  });

  client = stdenv.mkDerivation (finalAttrs: {
    inherit pname version src;

    sourceRoot = "${finalAttrs.src.name}/client";

    nativeBuildInputs = [
      cmake
      gcc
      python3
    ]
    ++ (with qt5; [
      qtbase
      qtwebsockets
    ]);

    dontWrapQtApps = true;
    buildPhase = ''
      mkdir -p client/Build
      cd client/Build
      cmake ..
    '';
  });
in
stdenv.mkDerivation {
  pname = "havoc-framework";
  version = "1.0.0";

  src = ./.;
}
```

I understand that these issues are no longer wanted. Feel free to close it. Ubuntu is working in some way.
