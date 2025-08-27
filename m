From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_immich_1.138.1_=E2=86=92_1.140.1?=
Date: Wed, 27 Aug 2025 02:28:49 +0000
Message-ID: <436076.c3226532927@nixpkgs.nixlore.dev>
In-Reply-To: <436076@nixpkgs.nixlore.dev>
References: <436076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436076#issuecomment-3226532927
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how to build immich-web:
```nix
stdenv.mkDerivation rec {
  pname = "immich-web";
  version = "1.139.4";

  src = fetchFromGitHub {
    owner = "immich-app";
    repo = "immich";
    tag = "v${version}";
    hash = "sha256-xPrEWKbvC9o/093+PVqchZDehnZUQLVxsFhmdBzGrW0=";
  };

  pnpmDeps = pnpm_10.fetchDeps {
    pname = "immich";
    inherit version src;
    fetcherVersion = 2;
    hash = "sha256-DIcUKuU+ToRh/kSLcs4ZEHy7zhFir2nlbRx+/kMagrA=";
  };

  nativeBuildInputs = [
    nodejs
    pnpm_10
    pnpm_10.configHook
  ];

  buildPhase = ''
    runHook preBuild

    pnpm --filter @immich/sdk build
    pnpm --filter immich-web build

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    cd web
    cp -r build $out

    runHook postInstall
  '';
}
```
We used to set `env.npm_config_build_from_source = "true"` but I don't see an equivalent option for pnpm (c.f. https://github.com/orgs/pnpm/discussions/5665). Any ideas?
We can maybe keep using the `npmBuildHook` if we copy around the sdk etc. but pnpm workspaces only work with pnpm.
